//
//  RecommendationViewModel.swift
//  movieDatabaseApp
//
//  Created by Rafik Altonchi on 2025-03-23.
//

import Foundation
import Observation
import SwiftData

@Observable
class RecommendationViewModel{
    private(set) var likedGenres: [Int] = []
    private(set) var allGenres: [Int] = []
    private(set) var genresAboveThreshold: [Int] = []
    private(set) var movies: [Movie] = []
    private(set) var watchlistMovies: [MovieEntity]
    private(set) var users: [User]
    
    
    private var viewModel = MovieViewModel()
    
    init(){
        self.users = []
        self.watchlistMovies = []
    }
    func processGenres() async {
        
        await getAllGenresFromWatchlist()
        await getAllGenresFromLikedMovies()
        
        let threshold: Double = 0.5
        // Step 1: Divide the arrays (likedGenresCount / allGenresCount)
        if let genreRatio = divideArrays(firstArray: allGenres, secondArray: likedGenres) {
            // Step 2: Filter genres above the threshold
            genresAboveThreshold = filterAboveThreshold(result: genreRatio, threshold: threshold)
            
            // Step 3: Sort the filtered genres by their value in descending order
            let topThreeGenres = genresAboveThreshold.sorted { genreRatio[$0]! > genreRatio[$1]! }.prefix(3)
            
            // Step 4: Update the genresAboveThreshold with the top 3 genres
            genresAboveThreshold = Array(topThreeGenres)
        }
        // For debugging
        print("Genres Above Threshold: \(genresAboveThreshold)")
    }
    func getRecommendedMovies() async -> [Movie]{
        await viewModel.fetchMoviesByGenres(genreIds: genresAboveThreshold)
        print("!!!THE TOP GENRES ARE \(genresAboveThreshold)!!!")
        print("!!Getting Recommended Movies!!")
        return viewModel.movieRecList
    }
    func getAllGenresFromLikedMovies() async {
        var genreIds: [Int] = []
        
        if let user = users.first, let watchlist = user.watchlist {
            let likedMovies = watchlist.movies.filter { $0.isLiked }
            
            for movie in likedMovies {
                await viewModel.fetchMovieDetails(movieId: movie.id)
                
                if let movieDetail = viewModel.movieDetail {
                    if let genres = movieDetail.genres {
                        genreIds.append(contentsOf: genres.map { $0.id })
                    }
                }
            }
        }
        likedGenres = genreIds
    }
    func getAllGenresFromWatchlist() async {
        var genreIds: [Int] = []
        
        if let user = users.first, let watchlist = user.watchlist {
            for movie in watchlist.movies {
                await viewModel.fetchMovieDetails(movieId: movie.id)
                
                if let movieDetail = viewModel.movieDetail {
                    if let genres = movieDetail.genres {
                        genreIds.append(contentsOf: genres.map { $0.id })
                    }
                }
            }
        }
        allGenres = genreIds
    }

    func divideArrays(firstArray: [Int], secondArray: [Int]) -> [Int: Double]? {
        let firstArrayCount = countElements(arr: firstArray)
        let secondArrayCount = countElements(arr: secondArray)
        
        var result = [Int: Double]()
        
        for num in secondArray {
            if let secondArrayValue = secondArrayCount[num],
               let firstArrayValue = firstArrayCount[num] {
                result[num] = Double(secondArrayValue) / Double(firstArrayValue)
            } else {
                result[num] = 0.0
            }
        }
        
        return result
    }

    func countElements(arr: [Int]) -> [Int: Int] {
        var count = [Int: Int]()
        for num in arr {
            count[num, default: 0] += 1
        }
        return count
    }

    func filterAboveThreshold(result: [Int: Double], threshold: Double) -> [Int] {
        var numbersAboveThreshold = [Int]()
        
        for (num, value) in result {
            if value > threshold {
                numbersAboveThreshold.append(num)
            }
        }
        
        return numbersAboveThreshold
    }
    func setData(users: [User], watchlistMovies: [MovieEntity]){
        self.users = users
        self.watchlistMovies = watchlistMovies
    }
}

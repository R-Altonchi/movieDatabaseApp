//
//  RecommendationView.swift
//  movieDatabaseApp
//
//  Created by Rafik Altonchi on 2025-03-12.
//

import SwiftUI
import SwiftData

struct RecommendationView: View {
    @State private var viewModel = MovieViewModel()
    @Environment(\.modelContext) private var modelContext
    @Query private var watchlistMovies: [MovieEntity]
    @Query private var users: [User]
    
    @State private var likedGenres: [Int] = []
    @State private var allGenres: [Int] = []
    @State private var genresAboveThreshold: [Int] = []
    
    let threshold: Double = 0.5 // You can set the threshold here (change it to whatever value you prefer)

    var body: some View {
        VStack {
            if !viewModel.movieRecList.isEmpty {
                            List(viewModel.movieRecList, id: \.id) { movie in
                                Text(movie.title)
                            }
                        } else {
                            Text("No recommendations available.")
                        }

                }
                .onAppear {
                    // Automatically call the functions when the view appears
                    Task {
                        await getAllGenresFromLikedMovies()
                        await getAllGenresFromWatchlist()
                        processGenres() // Process genres after both lists are populated
                        await viewModel.fetchMoviesByGenres(genreIds: genresAboveThreshold) // Fetch movies based on the genres above the threshold
                    }
                }
    }

    // Function to get all genres from liked movies (filtered from watchlist)
    private func getAllGenresFromLikedMovies() async {
        var genreIds: [Int] = []
        
        if let user = users.first, let watchlist = user.watchlist {
            let likedMovies = watchlist.movies.filter { $0.isLiked }
            
            await withTaskGroup(of: Void.self) { group in
                for movie in likedMovies {
                    group.addTask {
                        await viewModel.fetchMovieDetails(movieId: movie.id)
                        
                        if let movieDetail = viewModel.movieDetail {
                            if let genres = movieDetail.genres {
                                genreIds.append(contentsOf: genres.map { $0.id })
                            }
                        }
                    }
                }
            }
        }
        
        likedGenres = genreIds
    }

    // Function to get all genres from the entire watchlist (including all movies, not just liked)
    private func getAllGenresFromWatchlist() async {
        var genreIds: [Int] = []
        
        if let user = users.first, let watchlist = user.watchlist {
            await withTaskGroup(of: Void.self) { group in
                for movie in watchlist.movies {
                    group.addTask {
                        await viewModel.fetchMovieDetails(movieId: movie.id)
                        
                        if let movieDetail = viewModel.movieDetail {
                            if let genres = movieDetail.genres {
                                genreIds.append(contentsOf: genres.map { $0.id })
                            }
                        }
                    }
                }
            }
        }
        
        allGenres = genreIds
    }

    // Function to process the genres (count, divide, and filter based on threshold)
    private func processGenres() {
        // Step 1: Count occurrences of genres in both arrays
        let likedGenresCount = countElements(arr: likedGenres)
        let allGenresCount = countElements(arr: allGenres)
        
        // Step 2: Divide the arrays (likedGenresCount / allGenresCount)
        if let genreRatio = divideArrays(firstArray: allGenres, secondArray: likedGenres) {
            // Step 3: Filter genres above the threshold
            genresAboveThreshold = filterAboveThreshold(result: genreRatio, threshold: threshold)
        }
        
        // For debugging: print the genres above threshold
        print("Genres Above Threshold: \(genresAboveThreshold)")
    }

    // Count the occurrences of each genre in an array
    private func countElements(arr: [Int]) -> [Int: Int] {
        var count = [Int: Int]()
        for num in arr {
            count[num, default: 0] += 1
        }
        return count
    }

    // Divide the two arrays and return the ratio (liked vs all genres)
    private func divideArrays(firstArray: [Int], secondArray: [Int]) -> [Int: Double]? {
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

    // Filter out genres that are below the threshold
    private func filterAboveThreshold(result: [Int: Double], threshold: Double) -> [Int] {
        var numbersAboveThreshold = [Int]()
        
        for (num, value) in result {
            if value > threshold {
                numbersAboveThreshold.append(num)
            }
        }
        
        return numbersAboveThreshold
    }
}

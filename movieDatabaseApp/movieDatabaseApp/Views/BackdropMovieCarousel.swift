//
//  TopRatedMovieCarousel.swift
//  movieDatabaseApp
//
//  Created by Nicole Chiu on 2025-02-19.
//

import SwiftUI
import SwiftData

struct BackdropMovieCarousel: View {
    let title: String
    @State private var viewModel = MovieViewModel()
    @Environment(\.modelContext) private var modelContext
    @Query private var watchlistMovies: [MovieEntity]
    @Query private var users: [User]
    
    @State private(set) var likedGenres: [Int] = []
    @State private(set) var allGenres: [Int] = []
    @State private var genresAboveThreshold: [Int] = []
    @State private var movies: [Movie] = []
    
    let threshold: Double = 0.5 // You can set the threshold here (change it to whatever value you prefer)
    var body: some View {
        VStack(alignment: .leading) {
            Text(title)
                .font(.headline)
                .foregroundColor(Color.gray)
            Text("Based on your recent likes")
                .font(.footnote)
                .foregroundColor(Color.gray)
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack {
                    ForEach(movies, id: \.id) { movie in
                        NavigationLink(value: movie) {
                            BackdropCarouselImage(movie: movie)
                                .shadow(radius: 5, x: 5, y: 5)
                                .scrollTransition { content, phase in
                                    content
                                        .opacity(phase.isIdentity ? 1 : 0.4)
                                        .scaleEffect(y: phase.isIdentity ? 1 : 0.7)
                                }
                        }
                        .buttonStyle(PlainButtonStyle())
                        .foregroundColor(Color.gray.opacity(0.7))
                    }
                }
            }
        }
        .onAppear {
            // Automatically call the functions when the view appears
            Task {
                await getAllGenresFromLikedMovies()
                await getAllGenresFromWatchlist()
                processGenres() // Process genres after both lists are populated
                await viewModel.fetchMoviesByGenres(genreIds: genresAboveThreshold) // Fetch movies based on the genres above the threshold
                movies = viewModel.movieRecList
            }
        }
    }
    private func getAllGenresFromLikedMovies() async {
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
    private func getAllGenresFromWatchlist() async {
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
    private func processGenres() {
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
    
    private func divideArrays(firstArray: [Int], secondArray: [Int]) -> [Int: Double]? {
        // Implement your logic to divide arrays and return a dictionary of genre IDs to ratios
        // This is a placeholder implementation
        var result: [Int: Double] = [:]
        for genre in Set(firstArray) {
            let count1 = firstArray.filter { $0 == genre }.count
            let count2 = secondArray.filter { $0 == genre }.count
            result[genre] = Double(count2) / Double(count1)
        }
        return result
    }
    
    private func filterAboveThreshold(result: [Int: Double], threshold: Double) -> [Int] {
        // Implement your logic to filter genres above the threshold
        // This is a placeholder implementation
        return result.filter { $0.value > threshold }.map { $0.key }
    }
}



/* old code
import SwiftUI
struct BackdropMovieCarousel: View {
    
    let title: String
    let movies: [Movie]
    
    var body: some View {
        VStack(alignment: .leading){
            Text(title)
                .font(.headline)
                .foregroundColor(Color.gray)
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack {
                    ForEach(movies, id: \.id) { movie in
                        NavigationLink(value: movie){
                            BackdropCarouselImage(movie: movie)
                                .shadow(radius:5, x: 5, y: 5)
                                .scrollTransition{ content, phase in content
                                        .opacity(phase.isIdentity ? 1 : 0.4)
                                        .scaleEffect(y: phase.isIdentity ? 1 : 0.7)
                                }
                        }
                        .buttonStyle(PlainButtonStyle())
                        .foregroundColor(Color.gray.opacity(0.7))
                    }
                }
            }
        }
    }
}
#Preview {
}
*/

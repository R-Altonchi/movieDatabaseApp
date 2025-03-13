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
    
    @State var recMovieAmount = 5
    
    let threshold: Double = 0.5 // You can set the threshold here (change it to whatever value you prefer)

    var body: some View {
        VStack {
            if !viewModel.movieRecList.isEmpty {
                TabView{
                    ForEach(viewModel.movieRecList.prefix(recMovieAmount), id: \.id) { movie in
                        AsyncImage(url: URL(string: "https://image.tmdb.org/t/p/w500\(movie.backdropPath ?? "")")) { image in
                            image
                                .resizable()
                                            .scaledToFill()
                                            .aspectRatio(3/2, contentMode: .fit)
                                            .frame(width: 500, height: 500)
                                            .cornerRadius(10)
                        } placeholder: {
                            ZStack {
                                Rectangle()
                                    .fill(Color.gray.opacity(0.3))
                                    .frame(width: 500, height: 500)
                                    .cornerRadius(10)
                                ProgressView("Loading image")
                                    .font(.system(size: 10))
                            }
                        }
                        
                    }
                }
                .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never)) // Left-right sliding effect
                .frame(height: 400)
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
                .navigationDestination(for: Int.self) { movieId in // Use Int.self for movieId
                    MovieDetailView(movieId: movieId) // Pass movieId to MovieDetailView
                }
    }

    private func getAllGenresFromLikedMovies() async {
        var genreIds: [Int] = []
        
        if let user = users.first, let watchlist = user.watchlist {
            let likedMovies = watchlist.movies.filter { $0.isLiked }
            
            await withTaskGroup(of: Void.self) { group in
                for movie in likedMovies {
                    group.addTask {
                        await viewModel.fetchMovieDetails(movieId: movie.id)
                        
                        if let movieDetail = await viewModel.movieDetail {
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

    private func getAllGenresFromWatchlist() async {
        var genreIds: [Int] = []
        
        if let user = users.first, let watchlist = user.watchlist {
            await withTaskGroup(of: Void.self) { group in
                for movie in watchlist.movies {
                    group.addTask {
                        await viewModel.fetchMovieDetails(movieId: movie.id)
                        
                        if let movieDetail = await viewModel.movieDetail {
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

private func processGenres() {
        // Step 1: Divide the arrays (likedGenresCount / allGenresCount)
        if let genreRatio = divideArrays(firstArray: allGenres, secondArray: likedGenres) {
            // Step 2: Filter genres above the threshold
            genresAboveThreshold = filterAboveThreshold(result: genreRatio, threshold: threshold)
        }
        // For debugging
        print("Genres Above Threshold: \(genresAboveThreshold)")
    }
}

#Preview {
    RecommendationView()
}

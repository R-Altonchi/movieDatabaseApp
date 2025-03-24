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
    @Query private var watchlistMovies: [MovieEntity]
    @Query private var users: [User]
    @State private var recommendationViewModel = RecommendationViewModel()
    @State private var viewModel = MovieViewModel()
    @Environment(\.modelContext) private var modelContext
    @State private var movies: [Movie] = []
    
    var body: some View {
        VStack(alignment: .leading) {
            Text(title)
                .font(.headline)
                .foregroundColor(Color.white)
            Text("Based on your recent likes")
                .font(.footnote)
                .foregroundColor(Color.gray)
            
            TabView {
                ForEach(movies, id: \.id) { movie in
                    NavigationLink(value: movie) {
                        BackdropCarouselImage(movie: movie)
                            .shadow(radius: 5, x: 5, y: 5)
                    }
                    .buttonStyle(PlainButtonStyle())
                    .foregroundColor(Color.gray.opacity(0.7))
                }
            }
            .tabViewStyle(PageTabViewStyle(indexDisplayMode: .always)) // Add dots for pagination
            .frame(height: 250)
        }
        .onAppear() {
            Task {
                await getAllGenresFromWatchlist()
                await getAllGenresFromLikedMovies()
                await recommendationViewModel.processGenres()
                await viewModel.fetchMoviesByGenres(genreIds: recommendationViewModel.getRecommendedMovies())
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
        recommendationViewModel.setLikedGenres(liked: genreIds)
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
        recommendationViewModel.setAllGenres(watched: genreIds)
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

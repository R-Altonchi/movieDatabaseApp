//
//  HomeView.swift
//  movieDatabaseApp
//
//  Created by Nicole Chiu on 2025-02-19.
//

import SwiftUI

struct HomeView: View{
    @State var viewModel = MovieViewModel()
    private(set) var isFetched = false // dont want fetch multiple times
    //@State private var path = NavigationPath() only if u wna randomise/programmatically control paths
    
    var body: some View {
        NavigationStack{
            ScrollView(.vertical){
                VStack{
                    BackdropMovieCarousel(title: "Recommended for You")
                    MovieCarousel(title: "Top rated", movies: viewModel.topRatedMovies)
        
                    MovieCarousel(title: "Upcoming", movies: viewModel.upcomingMovies)
                    MovieCarousel(title: "Popular", movies: viewModel.popularMovies)
                }
            }
            .padding(.vertical) // space between home and carousel
            .navigationTitle("Home")
            .navigationDestination(for:Movie.self) {movie in
                MovieDetailView(movieId: movie.id)
            }
            .task {
                
                if !isFetched {
                    await viewModel.fetchMovies(endpoint: "popular")
                    await viewModel.fetchMovies(endpoint: "upcoming")
                    await viewModel.fetchMovies(endpoint: "top_rated")
                }
            }
        }
    }
}

#Preview {
    HomeView()
}

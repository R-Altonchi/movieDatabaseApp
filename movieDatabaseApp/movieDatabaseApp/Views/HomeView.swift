//
//  HomeView.swift
//  movieDatabaseApp
//
//  Created by Nicole Chiu on 2025-02-19.
//

import SwiftUI

struct HomeView: View{
    @State var viewModel = MovieViewModel()
    //@State private var path = NavigationPath() only if u wna randomise/programmatically control paths 
    
    var body: some View {
        NavigationStack{
            ScrollView(.vertical){
                VStack{
                    
                    BackdropMovieCarousel(title: "Top rated", movies: viewModel.topRatedMovies)
                    
                    MovieCarousel(title: "Upcoming", movies: viewModel.upcomingMovies)
                    MovieCarousel(title: "Popular", movies: viewModel.popularMovies)
                }
            }
            .padding(.vertical)
            .navigationTitle("Home")
            .navigationDestination(for:Movie.self) {movie in
            MovieDetailView(movie: movie)
        }
    }
}

}
#Preview {
    HomeView()
}

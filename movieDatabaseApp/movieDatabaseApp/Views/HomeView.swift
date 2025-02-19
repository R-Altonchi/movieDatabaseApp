//
//  HomeView.swift
//  movieDatabaseApp
//
//  Created by Nicole Chiu on 2025-02-19.
//

import SwiftUI

struct HomeView: View{
    @StateObject var viewModel = MovieViewModel()
    
    var body: some View {
        ScrollView(.vertical){
            VStack{
                
                BackdropMovieCarousel(title: "Top rated", movies: viewModel.topRatedMovies)
                
                MovieCarousel(title: "Upcoming", movies: viewModel.upcomingMovies)
                               MovieCarousel(title: "Popular", movies: viewModel.popularMovies)
            }
            .padding(.vertical)
        }
        .navigationTitle("Home")
    }
}

#Preview {
    HomeView()
}

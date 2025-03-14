//
//  MovieWatchlistItem.swift
//  movieDatabaseApp
//
//  Created by Nicole Chiu on 2025-03-12.
//
import SwiftUI
import SwiftData

struct MovieWatchlistItem: View {
    let movie: MovieEntity
    @State private var viewModel = MovieViewModel()
    @State private var movieDetails: Movie? // nil, Movie datamodel
    
    var body: some View {
        NavigationLink {
            MovieDetailView(movieId: movie.id) // entity id
        } label: {
            VStack(alignment: .leading, spacing: 4) {
                if let movieDetails = movieDetails {
                    AsyncImage(url: URL(string: "https://image.tmdb.org/t/p/w500\(movieDetails.backdropPath ?? "")")) { image in
                        image
                            .resizable()
                            .scaledToFill()
                            .frame(width: 200, height: 120)
                            .cornerRadius(10)
                            .overlay(
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke(Color.gray.opacity(0.3), lineWidth: 1))
                    } placeholder: {
                        //error if this is deleted
                    }
                   Text(movieDetails.title)
                        .font(.subheadline)
                        .lineLimit(1)
                        .frame(maxWidth: .infinity, alignment: .leading)
                } else {
                    ZStack {
                        Rectangle()
                            .fill(Color.gray.opacity(0.3))
                            .frame(width: 200, height: 120)
                            .cornerRadius(10)
                        ProgressView("Loading image")
                            .font(.system(size: 10))
                    }
                }
            }
        }
        .task {
            await viewModel.fetchMovieDetails(movieId: movie.id) // stored movie.id
        }
        // need to observe changes to viewmodel, the update needs to be set to newValue, _ for oldValue we don't need
        .onChange(of: viewModel.movieDetail) { _, newValue in
            movieDetails = newValue
            
        }
    }
}



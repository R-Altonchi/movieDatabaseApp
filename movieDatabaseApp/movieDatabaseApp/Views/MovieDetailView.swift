//
//  MovieDetailView.swift
//  movieDatabaseApp
//
//  Created by Nicole Chiu on 2025-02-27.
//

import SwiftUI

struct MovieDetailView: View {
    let movie: Movie
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading) {
                AsyncImage(url: URL(string: "https://image.tmdb.org/t/p/w500\(movie.backdropPath ?? "")")) { image in
                    image
                        .resizable()
                        .frame(height: 250)
                        .clipped()
                } placeholder: {
                    Rectangle()
                        .fill(Color.gray.opacity(0.3))
                        .frame(height: 250)
                }
            }
        }
    }
}

#Preview{
    MovieDetailView()
}


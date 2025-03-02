//
//  MovieDetailView.swift
//  movieDatabaseApp
//
//  Created by Nicole Chiu on 2025-02-27.
//
// clipped() www.devtechie.com/swiftui_imageview_clipped
// masking or overlay????? youtube.com/watch?v=mR7_GBIv3nM
// dtundwal.medium.com/mastering-masking-in-swiftui-a-guide-to-dynamic-uis-38928b35cafb
// www.hackingwithswift.com/quick-start/swiftui/how-to-render-a-gradient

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
                        //.clipped()
                        .overlay(
                            LinearGradient(gradient: Gradient(colors: [.black, .clear]), startPoint: .top, endPoint: .bottom)
                        )
                } placeholder: {
                    Rectangle()
                        .fill(Color.gray.opacity(0.3))
                        .frame(height: 250)
                }
            }
        }
    }
}

#Preview {
    MovieDetailView(movie: Movie(
        id: 1,
        title: "Inception",
        posterPath: "/qJ2tW6WMUDux911r6m7haRef0WH.jpg",
        backdropPath: "/s3TBrRGB1iav7gFOCNx3H31MoES.jpg",
        originalTitle: "Inception",
        voteAverage: 8.8,
        overview: "A thief who enters the dreams of others to steal their secrets gets a chance to erase his criminal history.",
        popularity: 98.7,
        releaseDate: "2010-07-16"
    ))
}



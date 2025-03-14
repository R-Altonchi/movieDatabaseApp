//
//  PosterCarouselImage.swift
//  movieDatabaseApp
//
//  Created by Nicole Chiu on 2025-03-14.
//

import SwiftUI

struct PosterCarouselImage: View {
    let movie: Movie
    
    var body: some View {
        VStack(alignment: .leading) {
            AsyncImage(url: URL(string: "https://image.tmdb.org/t/p/w500\(movie.posterPath ?? "")")) { image in
                image
                    .resizable()
                    .scaledToFill()
                    .frame(width: 150, height: 220)
                    .cornerRadius(10)
                    .overlay(
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(Color.gray.opacity(0.3), lineWidth: 1))
                
            } placeholder: {
                ZStack{
                    Rectangle()
                        .fill(Color.gray.opacity(0.3))
                        .frame(width: 150, height: 220)
                        .cornerRadius(10)
                    ProgressView("Loading image")
                        .font(.system(size:12))
                }
            }
            
            Text(movie.title)
                .font(.subheadline)
                .lineLimit(1)
                .frame(width: 150, alignment: .leading)
        }
    }
}
#Preview {
}

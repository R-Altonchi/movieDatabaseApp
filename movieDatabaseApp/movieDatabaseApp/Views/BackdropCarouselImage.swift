//
//  BackdropCarousel.swift
//  movieDatabaseApp
//
//  Created by Nicole Chiu on 2025-02-19.
//
//  can use enum cases with AsyncImage too but placeholder cleaner?

import SwiftUI


struct BackdropCarouselImage: View {
    let movie: Movie
    
    var body: some View {
        VStack(alignment: .leading) {
            
                AsyncImage(url: URL(string: "https://image.tmdb.org/t/p/w500\(movie.backdropPath ?? "")")) { image in
                    image
                        .resizable()
                        .scaledToFill()
                        .frame(width: 350, height: 200)
                        .cornerRadius(10)
                        .overlay(
                            RoundedRectangle(cornerRadius: 10)
                                .stroke(Color.gray.opacity(0.3), lineWidth: 1))
                } placeholder: {
                    ZStack{
                        Rectangle()
                            .fill(Color.gray.opacity(0.3))
                            .frame(width: 350, height: 200)
                            .cornerRadius(10)
                            ProgressView("Loading image")
                            .font(.system(size:12))
                        
                    }
                }
                
            
            Text(movie.title)
                .font(.subheadline)
                .lineLimit(1)
                .frame(width: 350, alignment: .leading)
        }
    }
}

#Preview {
}

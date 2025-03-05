//
//  TopRatedMovieCarousel.swift
//  movieDatabaseApp
//
//  Created by Nicole Chiu on 2025-02-19.
//

import SwiftUI

struct BackdropMovieCarousel: View {
    
    let title: String
    let movies: [Movie]
    
    var body: some View {
        VStack(alignment: .leading){
            Text(title)
                .font(.title2)
                .bold()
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
    BackdropMovieCarousel(
        title: "Top Rated Movies",
        movies: [
            Movie(id: 1,
                  title: "Inception",
                  posterPath: "/qJ2tW6WMUDux911r6m7haRef0WH.jpg",
                  backdropPath: "/s3TBrRGB1iav7gFOCNx3H31MoES.jpg"),
            Movie(id: 2,
                  title: "The Dark Knight",
                  posterPath: "/qJ2tW6WMUDux911r6m7haRef0WH.jpg",
                  backdropPath: "/s3TBrRGB1iav7gFOCNx3H31MoES.jpg")
        ]
    )
}

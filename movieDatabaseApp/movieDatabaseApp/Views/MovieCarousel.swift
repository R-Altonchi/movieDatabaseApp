//
//  MovieCarousel.swift
//  movieDatabaseApp
//
//  Created by Nicole Chiu on 2025-02-19.

//  Text fonts swiftyplace.com/blog/swiftui-font-and-texts
//  Carousel + animation  medium.com/@kusalprabathrajapaksha/animated-carousel-view-swiftui-cee1954f0be7


//  Ask Garrit if should place imageURL in data model

import SwiftUI

struct MovieCarousel: View {
    let title: String
    let movies: [Movie]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20){
            Text(title)
                .font(.headline)
                .foregroundColor(Color.gray)
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack {
                    ForEach(movies, id: \.id) { movie in NavigationLink(value: movie) {
                            PosterCarouselImage(movie: movie)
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
            .padding(.horizontal)
        }
    }
}

// put this in seperate file later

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
    MovieCarousel(
        title: "Top Rated Movies",
        movies: [
            Movie(id: 1,
                  title: "Inception",
                  posterPath: "/qJ2tW6WMUDux911r6m7haRef0WH.jpg",
                  backdropPath: "/s3TBrRGB1iav7gFOCNx3H31MoES.jpg"),
            Movie(id: 2,
                  title: "The Dark Knight",
                  posterPath: "/rCzpDGLbL4U2X1M4hU9f1t4I7T7a.jpg",
                  backdropPath: "/kxq0V3wYhNOlA8VqgZO2QXKkCyy.jpg"),
            Movie(id: 3,
                  title: "Interstellar",
                  posterPath: "/gEU2QniE6E77NI6l2pNXjK3kS5C.jpg",
                  backdropPath: "/3U8k6kV4ldYyVjeD6gqgD6lMEwo.jpg")
        ]
    )
}

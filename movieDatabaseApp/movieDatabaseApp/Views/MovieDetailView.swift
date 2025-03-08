//
//  MovieDetailView.swift
//  movieDatabaseApp
//
//  Created by Nicole Chiu on 2025-02-27.
//
// -- LINKS BELOW FOR MASKING + OVERLAYING LINEAR GRADIENTS --
// youtube.com/watch?v=mR7_GBIv3nM
// dtundwal.medium.com/mastering-masking-in-swiftui-a-guide-to-dynamic-uis-38928b35cafb
// lineargradients hackingwithswift.com/quick-start/swiftui/how-to-render-a-gradient
//
// -- LINKS BELOW FOR BUTTONS -
// hackingwithswift.com/quick-start/swiftui/how-to-create-a-tappable-button
// hackingwithswift.com/books/ios-swiftui/buttons-and-images
// 
// implementing show more/show less chatgpt.com/share/67c97f01-3d00-8010-92bb-1402abb82bb0

import SwiftUI

struct MovieDetailView: View {
    let movieId: Int
    @State private var viewModel = MovieViewModel() // private(set) not rendering directors for backdropcarousel
    @State private var addedToWatchList = false
    @State private var addedToFavourite = false
    
    var body: some View {
        ScrollView {
            
            if let movie = viewModel.movieDetail {
                ZStack(alignment: .leading) {
                    VStack(alignment: .leading){
                        AsyncImage(url: URL(string: "https://image.tmdb.org/t/p/w500\(movie.backdropPath ?? "")")) { image in
                            image
                                .resizable()
                                .frame(height: 250)
                                .overlay(
                                    LinearGradient(gradient: Gradient(colors: [.clear,.black]), startPoint: .top, endPoint: .bottom)
                                )
                        } placeholder: {
                            Rectangle()
                                .fill(Color.gray.opacity(0.3))
                                .frame(height: 250)
                        }
                        
                        HStack{
                            Text(movie.title)
                                .font(.title)
                                .padding(.leading, 20)
                            
                            Spacer()
                            Button{
                                addedToWatchList.toggle()
                            } label: {
                                Label(addedToWatchList ? "" : "",
                                      systemImage: addedToWatchList ? "checkmark.circle.fill" : "plus.circle")
                                .font(.system(size:25))
                            }
                            .buttonStyle(PlainButtonStyle())
                            .foregroundColor(Color.gray)
                            
                            Button{
                                addedToFavourite.toggle()
                            } label: {
                                Label(addedToFavourite ? "" : "",
                                      systemImage: addedToFavourite ? "star.fill" : "star")
                                .font(.system(size:25))
                                
                            }
                            
                            .buttonStyle(PlainButtonStyle())
                            .foregroundColor(Color.gray)
                            
                        }
                        
                        
                        let directors = movie.crew?.filter { $0.job == "Director" } ?? []
                        
                        Text(movie.releaseDate.prefix(4))
                            .font(.subheadline)
                            .padding(.leading, 20)
                        Text("Genres: \(movie.genres?.map { $0.name }.joined(separator: ", ") ?? "N/A")")
                            .font(.subheadline)
                            .padding(.leading, 20)
                        Text(movie.overview ?? "No overview available.")
                            .padding(20)
                        Spacer()
                        
                        Text("Starring: ")
                            .padding(.leading, 20)
                        Text("\(movie.cast?.map { $0.name }.joined(separator: ", ") ?? "N/A")")
                            .padding(.leading, 20)
                        
                        if !directors.isEmpty {
                            Text("Director: ")
                                .padding(.leading, 20)
                            Text("\(directors.map { $0.name }.joined(separator: ", "))")
                                .padding(.leading, 20)
                        } else {
                            Text("Director: ")
                        }
                        
                    }
                }
            }
        }
        .edgesIgnoringSafeArea(.top)
        .task {
            await viewModel.fetchFullMovieDetails(movieId: movieId)
        }
    }
}


#Preview {
}



//
//  SearchView.swift
//  movieDatabaseApp
//
//  Created by Rafik Altonchi on 2025-02-21.
//
import SwiftUI

struct SearchView: View {
    @State var viewModel = MovieViewModel()
    @State private var searchText: String = ""
    @State private var debounceTimer: Timer? = nil
    
    // Define the layout of the grid
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    var body: some View {
        NavigationView {
            ScrollView(.vertical) {
                VStack {
                    TextField("Search", text: $searchText)
                        .padding()
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .onChange(of: searchText, { oldValue, newValue in
                            debounceTimer?.invalidate()
                            debounceTimer = Timer.scheduledTimer(withTimeInterval: 0.2, repeats: false) { _ in
                                viewModel.searchMovies(query: newValue)
                            }
                        })
                    
                    // Use LazyVGrid to display movies in columns
                    LazyVGrid(columns: columns, spacing: 20) {
                        ForEach(viewModel.searchResults, id: \.id) { movie in
                            NavigationLink(value: movie.id) { // Pass movie.id instead of movie
                                VStack {
                                    AsyncImage(url: URL(string: "https://image.tmdb.org/t/p/w500\(movie.posterPath ?? "")")) { image in
                                        image
                                            .resizable()
                                            .scaledToFill()
                                            .frame(width: 75, height: 110)
                                            .cornerRadius(10)
                                    } placeholder: {
                                        ZStack {
                                            Rectangle()
                                                .fill(Color.gray.opacity(0.3))
                                                .frame(width: 75, height: 110)
                                                .cornerRadius(10)
                                            ProgressView("Loading image")
                                                .font(.system(size: 10))
                                        }
                                    }
                                    Text(movie.title)
                                        .font(.caption)
                                        .multilineTextAlignment(.center)
                                        .lineLimit(1)
                                }
                            }
                            .buttonStyle(PlainButtonStyle())
                        }
                    }
                    .padding(.horizontal)
                }
                .padding(.vertical)
            }
            .navigationTitle("Search")
            .navigationDestination(for: Int.self) { movieId in // Use Int.self for movieId
                MovieDetailView(movieId: movieId) // Pass movieId to MovieDetailView
            }
        }
    }
}

#Preview {
    SearchView()
}

//
//  WatchlistView.swift
//  movieDatabaseApp
//
//  Created by Nicole Chiu on 2025-03-09.
// hackingwithswift.com/quick-start/swiftui/how-to-position-views-in-a-grid-using-lazyvgrid-and-lazyhgrid

import SwiftUI
import SwiftData

struct WatchlistView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var users: [User]
    
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVGrid(columns: columns) {
                    if let user = users.first, let watchlist = user.watchlist {
                        ForEach(watchlist.movies) { movie in
                            MovieCard(movie: movie)
                        }
                    }
                }
            }
            .navigationTitle("Watchlist")
        }
    }
}

// need to move this later, also not displaying/fetching directly
struct MovieCard: View {
    let movie: MovieEntity
    
    var body: some View {
        NavigationLink {
            MovieDetailView(movieId: movie.id)
        } label: {
            VStack(alignment: .leading, spacing: 4) {
                AsyncImage(url: URL(string: "https://image.tmdb.org/t/p/w500\(movie.backdropPath ?? "")")) { image in
                    image
                        .resizable()
                        .scaledToFill()
                        .frame(width: 200, height: 120)
                        .cornerRadius(10)
                } placeholder: {
                    ZStack {
                        Rectangle()
                            .fill(Color.gray.opacity(0.3))
                            .frame(width: 200, height: 120)
                            .cornerRadius(10)
                        ProgressView("Loading image")
                            .font(.system(size: 10))
                    }
                }
                Text(movie.title)
                    .font(.subheadline)
                    .lineLimit(1)
            }
        }
    }
}



#Preview {
    WatchlistView()
}

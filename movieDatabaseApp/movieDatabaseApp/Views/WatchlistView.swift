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
                    if let user = users.first, let watchlist = user.watchlist{
                        ForEach(watchlist.movies) { movie in
                            MovieWatchlistItem(movie: movie)
                        }
                    } else {
                        Text("No movies yet")
                    }
                }
            }
            .navigationTitle("Watchlist")
            .buttonStyle(PlainButtonStyle())
            .foregroundColor(Color.gray.opacity(0.7))
                    }
                }
            }
        
#Preview {
    WatchlistView()
}

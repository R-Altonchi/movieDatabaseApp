//
//  ContentView.swift
//  movieDatabaseApp
//
//  Created by Nicole Chiu on 2025-02-18.
//

import SwiftUI

struct ContentView: View {
    @StateObject var viewModel = MovieViewModel()
    
    var body: some View {
        TabView {
            // home
            NavigationStack {
                HomeView(viewModel: viewModel)
            }
            .tabItem {
                Label("Home", systemImage: "house.fill")
            }
            NavigationStack {
                SearchView(viewModel: viewModel)
            }
            .tabItem {
                Label("Search", systemImage: "magnifyingglass")
            }
            // watch list
            NavigationStack {
                // redirect to movieDetail upon click
                // redirect to detail upon click
            }
            .tabItem {
                Label("Watch List", systemImage: "list.bullet")
            }
            
            // basically a copy of watch list
            NavigationStack {
            }
            .tabItem {
                Label("Favorites", systemImage: "heart.fill")
            }
            
        }
    }
}

#Preview {
    ContentView()
}

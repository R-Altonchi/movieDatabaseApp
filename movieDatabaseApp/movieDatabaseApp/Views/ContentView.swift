//
//  ContentView.swift
//  movieDatabaseApp
//
//  Created by Nicole Chiu on 2025-02-18.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var users: [User]
    @State private var textInput = ""
    @State var viewModel = MovieViewModel()
    
    
    var body: some View {
        if !users.isEmpty{
            TabView {
                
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
                
                NavigationStack {
                    WatchlistView()
                }
                .tabItem {
                    Label("Watch List", systemImage: "list.bullet")
                }
            }
        } else {
            EnterUserView(textInput: $textInput)
        }
        
    }
}

#Preview {
    ContentView()
}

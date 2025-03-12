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
    @State var viewModel = MovieViewModel()
    @State private var textInput = ""
    @State private var usernameExist: Bool = false
    
    
    var body: some View {
        if usernameExist{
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
                NavigationStack {
                    RecommendationView()
                }
                .tabItem {
                    Label("Watch List", systemImage: "list.bullet")
                }

            }
        } else {
            VStack {
                TextField("Enter your username", text: $textInput)
                    .onSubmit{
                        let newUser = User(name: textInput)
                        modelContext.insert(newUser)
                        textInput = ""
                        usernameExist = true
                        print("New user created: \(newUser.name), Watchlist ID: \(newUser.watchlist?.id ?? UUID())")
                }
            }
            
            .onAppear {
                if !users.isEmpty {
                    usernameExist = true
                }
            }
            .navigationTitle("Enter Username")
        }
        
    }
}


#Preview {
    ContentView()
}

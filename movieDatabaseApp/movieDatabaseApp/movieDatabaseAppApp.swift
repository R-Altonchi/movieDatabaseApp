//
//  movieDatabaseAppApp.swift
//  movieDatabaseApp
//
//  Created by Nicole Chiu on 2025-02-18.
//

import SwiftUI
import SwiftData

@main
struct movieDatabaseAppApp: App {
    var sharedModelcontainer: ModelContainer = {
        let schema = Schema([
            MovieEntity.self,
            Watchlist.self
        ])
        let modelConfiguration = ModelConfiguration(schema: schema,
                                                    isStoredInMemoryOnly: false)
        
        do {
            return try ModelContainer(for:schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()
    var body: some Scene {
        WindowGroup {
            ContentView()
                .preferredColorScheme(.dark)
        }
        .modelContainer(sharedModelcontainer)
    }
}

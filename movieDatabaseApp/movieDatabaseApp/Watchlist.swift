//
//  Watchlist.swift
//  movieDatabaseApp
//
//  Created by Nicole Chiu on 2025-03-09.
//

import Foundation
import SwiftData

@Model
final class Watchlist {
    var id: UUID
    var name: String
    var movies: [MovieEntity] 

    init(id: UUID = UUID(), name: String, movies: [MovieEntity] = []) {
        self.id = id
        self.name = name
        self.movies = movies
    }
}

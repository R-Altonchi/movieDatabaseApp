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
    @Attribute(.unique) private(set) var id = UUID()
    var movies: [MovieEntity]
    @Relationship(deleteRule: .nullify) var user: User?

    init(id: UUID = UUID(), movies: [MovieEntity] = [], user: User? = nil) {
        self.id = id
        self.movies = movies
        self.user = user
    }
}

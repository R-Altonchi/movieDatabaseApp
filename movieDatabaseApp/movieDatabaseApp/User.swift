//
//  User.swift
//  movieDatabaseApp
//
//  Created by Nicole Chiu on 2025-03-11.
//

import Foundation
import SwiftData

@Model
final class User {
    @Attribute(.unique) private(set) var id = UUID()
    var name: String
    @Relationship(deleteRule: .cascade, inverse: \Watchlist.user) var watchlist: Watchlist?
    
    init(name: String) {
        self.name = name
        self.watchlist = Watchlist(user:self)
    }
}

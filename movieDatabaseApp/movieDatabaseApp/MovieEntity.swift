//
//  MovieEntity.swift
//  movieDatabaseApp
//
//  Created by Nicole Chiu on 2025-03-09.
//

import Foundation
import SwiftData

@Model
final class MovieEntity {
    var id : Int
    var isInWatchlist: Bool
    
    init(id: Int, isInWatchlist: Bool = false) {
        self.id = id
        self.isInWatchlist = isInWatchlist
    }
}

// ADD relationship deletion rules @Relationship



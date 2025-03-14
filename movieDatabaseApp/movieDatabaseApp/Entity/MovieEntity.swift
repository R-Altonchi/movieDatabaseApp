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
    var isLiked: Bool
    
    init(id: Int, isInWatchlist: Bool = false, isLiked: Bool = false) {
        self.id = id
        self.isInWatchlist = isInWatchlist
        self.isLiked = isLiked
    }
}

// ADD relationship deletion rules @Relationship



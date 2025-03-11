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
    var backdropPath: String?
    var title: String
    var isInWatchlist: Bool
    
    init(id: Int, backdropPath: String? = nil, title: String = "", isInWatchlist: Bool = false) {
        self.id = id
        self.isInWatchlist = isInWatchlist
        self.backdropPath = backdropPath
        self.title = title
    }
}

// ADD relationship deletion rules @Relationship



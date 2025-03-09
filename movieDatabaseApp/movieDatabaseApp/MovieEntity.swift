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
    var title: String
    var overview: String
    var releaseDate: String
    var posterPath: String?
    var backdropPath: String?
    var genres: [String]
    var cast: [Cast]
    var crew: [Crew]
    var isInWatchlist: Bool
}

// ADD relationship deletion rules @Relationship




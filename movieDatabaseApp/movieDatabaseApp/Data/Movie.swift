//
//  Movie.swift
//  movieDatabaseApp
//
//  Created by Nicole Chiu on 2025-02-18.
//

import Foundation

struct Movie: Decodable, Hashable {
    
    let originalTitle: String
    let title: String
    let voteAverage: Double
    let id: Int
    let overview: String?
    let popularity: Double
    let posterPath: String? // portrait, use this in detail and carousel later probably
    let backdropPath: String? // wide screen use for header?
    let releaseDate: String
    let genres: [Genre]? // immutable -> should actaully be a string array because we are using moviedetails endpoint now, not fetchcmovies
    var cast: [Cast]?
    var crew: [Crew]?
    
}

  
    
/*    init(id: Int, title: String, posterPath: String?, backdropPath: String?,
            originalTitle: String = "Unknown", voteAverage: Double = 0.0,
         overview: String? = nil, popularity: Double = 0.0, releaseDate: String = "N/A") {
        self.id = id
        self.title = title
        self.posterPath = posterPath
        self.backdropPath = backdropPath
        self.originalTitle = originalTitle
        self.voteAverage = voteAverage
        self.overview = overview
        self.popularity = popularity
        self.releaseDate = releaseDate
    }
    
    var isWatched: Bool {
        return MovieViewModel.shared.getWatchedMovies().contains(self.id)
}
*/

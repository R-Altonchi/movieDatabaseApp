//
//  Credits.swift
//  movieDatabaseApp
//
//  Created by Nicole Chiu on 2025-03-06.
//

import Foundation

struct Credits: Decodable, Hashable{
    let cast: [Cast]
    let crew: [Crew]
}

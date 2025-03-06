//
//  Cast.swift
//  movieDatabaseApp
//
//  Created by Nicole Chiu on 2025-03-05.
//

import Foundation

struct Cast: Decodable, Hashable {
    let id: Int
    let name: String
    let character: String
}

//
//  RecommendationLogic.swift
//  movieDatabaseApp
//
//  Created by Rafik Altonchi on 2025-03-10.
//

import Foundation

// Watchlist.movie.saved.genre
// For each movie is saved
// WatchedGenre[insert genres]
//
// Watchlist.movie.liked.genre
// For each movie is liked
// LikedGenre[insert genres]
//
func divideArrays(firstArray: [Int], secondArray: [Int]) -> [Int: Double]? {
    let firstArrayCount = countElements(arr: firstArray)
    let secondArrayCount = countElements(arr: secondArray)
    
    var result = [Int: Double]()
    
    for num in secondArray {
        if let secondArrayValue = secondArrayCount[num],
           let firstArrayValue = firstArrayCount[num] {
            result[num] = Double(secondArrayValue) / Double(firstArrayValue)
        } else {
            result[num] = 0.0
        }
    }
    
    return result
}

func countElements(arr: [Int]) -> [Int: Int] {
    var count = [Int: Int]()
    for num in arr {
        count[num, default: 0] += 1
    }
    return count
}

func filterAboveThreshold(result: [Int: Double], threshold: Double) -> [Int] {
    var numbersAboveThreshold = [Int]()
    
    for (num, value) in result {
        if value > threshold {
            numbersAboveThreshold.append(num)
        }
    }
    
    return numbersAboveThreshold
}


//
//

//
//  RecommendationViewModel.swift
//  movieDatabaseApp
//
//  Created by Rafik Altonchi on 2025-03-23.
//

import Foundation
import Observation
import SwiftData

@Observable
class RecommendationViewModel{
    private(set) var likedGenres: [Int] = []
    private(set) var allGenres: [Int] = []
    private(set) var genresAboveThreshold: [Int] = []
    private(set) var movies: [Movie] = []

    
    init(){

    }
    
    func setAllGenres(watched: [Int]){
        allGenres = watched
    }
    func setLikedGenres(liked: [Int]){
        likedGenres = liked
    }
    
    func processGenres() async {
        
        let threshold: Double = 0.5
        // Step 1: Divide the arrays (likedGenresCount / allGenresCount)
        if let genreRatio = divideArrays(firstArray: allGenres, secondArray: likedGenres) {
            // Step 2: Filter genres above the threshold
            genresAboveThreshold = filterAboveThreshold(result: genreRatio, threshold: threshold)
            
            // Step 3: Sort the filtered genres by their value in descending order
            let topThreeGenres = genresAboveThreshold.sorted { genreRatio[$0]! > genreRatio[$1]! }.prefix(3)
            
            // Step 4: Update the genresAboveThreshold with the top 3 genres
            genresAboveThreshold = Array(topThreeGenres)
        }
        // For debugging
        print("Genres Above Threshold: \(genresAboveThreshold)")
    }
    func getRecommendedMovies()  -> [Int]{
         return genresAboveThreshold
    }
    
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

}

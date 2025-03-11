//
//  ReccomendationTest.swift
//  movieDatabaseAppTests
//
//  Created by Rafik Altonchi on 2025-03-11.
//

import Testing
@testable import movieDatabaseApp
import XCTest

struct ReccomendationTest {

    @Test("Test the counting")
    func testCountElements() {
            let inputArray = [1, 2, 2, 3, 3, 3]
            let expectedOutput = [1: 1, 2: 2, 3: 3]
            
            let result = countElements(arr: inputArray)
            
            XCTAssertEqual(result, expectedOutput, "The element counts are incorrect.")
        }
        
    @Test("Test dividing with matching elements")
        func testDivideArrayshMatchingElements() {
            let firstArray = [1, 2, 2, 3]
            let secondArray = [2, 3]
            
            let expectedOutput: [Int: Double] = [2: 1.0, 3: 1.0]
            
            let result = divideArrays(firstArray: firstArray, secondArray: secondArray)
            
            XCTAssertEqual(result, expectedOutput, "The division result is incorrect.")
        }
        
    @Test("Test dividing with no matching elements")
        func testDivideArraysNoMatchingElements() {
            let firstArray = [1, 2, 2, 3]
            let secondArray = [4, 5]
            
            let expectedOutput: [Int: Double] = [4: 0.0, 5: 0.0]
            
            let result = divideArrays(firstArray: firstArray, secondArray: secondArray)
            
            XCTAssertEqual(result, expectedOutput, "The result for non-matching elements should be 0.0.")
        }
        
    @Test("Test dividing with mixed elements")
        func testDivideArraysMixedElements() {
            let firstArray = [1, 2, 2, 3]
            let secondArray = [2, 3, 4]
            
            let expectedOutput: [Int: Double] = [2: 1.0, 3: 1.0, 4: 0.0]
            
            let result = divideArrays(firstArray: firstArray, secondArray: secondArray)
            
            XCTAssertEqual(result, expectedOutput, "The result is incorrect for mixed matching/non-matching elements.")
        }
        
    @Test("Test Filtering above the threshold")
        func testFilterAboveThreshold() {
            let result = [1: 2.5, 2: 1.5, 3: 3.5]
            let threshold: Double = 2.0
            
            let expectedOutput = [1, 3]
            
            let filtered = filterAboveThreshold(result: result, threshold: threshold)
            
            XCTAssertEqual(filtered, expectedOutput, "The filtered result above threshold is incorrect.")
        }
        
    @Test("Test Filtering with no elements above the threshold")
        func testFilterAboveThresholdElementBelowThreshold() {
            let result = [1: 1.5, 2: 1.0, 3: 1.9]
            let threshold: Double = 2.0
            
            let expectedOutput: [Int] = []
            
            let filtered = filterAboveThreshold(result: result, threshold: threshold)
            
            XCTAssertEqual(filtered, expectedOutput, "The filtered result should be empty when no values are above the threshold.")
        }
        
    @Test("Test Filtering all elements above the threshold")
        func testFilterAboveThresholdElementsAboveThreshold() {
            let result = [1: 5.0, 2: 6.0, 3: 10.0]
            let threshold: Double = 2.0
            
            let expectedOutput = [1, 2, 3]
            
            let filtered = filterAboveThreshold(result: result, threshold: threshold)
            
            XCTAssertEqual(filtered, expectedOutput, "All elements should be included when above the threshold.")
        }


}

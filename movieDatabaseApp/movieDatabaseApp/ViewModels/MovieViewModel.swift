//
//  movieManager.swift
//  movieDatabaseApp
//
//  Created by Nicole Chiu on 2025-02-18.
//
//  API setup: www.youtube.com/watch?v=ERr0GXqILgc

import Foundation
import Observation
import SwiftData

// published is used to mark property as observable?

@Observable
class MovieViewModel {
    private(set) var popularMovies: [Movie] = []
    private(set) var upcomingMovies: [Movie] = []
    private(set) var topRatedMovies: [Movie] = []
    private(set) var movieDetail: Movie?
    private(set) var movieRecList: [Movie] = []
    
    var searchResults: [Movie] = []
    var searchQuery: String = ""
    
    init(){
    }
    
    private func getAPIKey() -> String {
        guard let apiKey = Bundle.main.infoDictionary?["TMDB_API_KEY"] as? String else {
            fatalError("api not found check info.plist")
        }
        return apiKey
    }
    
    func fetchMovies(endpoint: String) async {
        let apiKey = getAPIKey()
        let urlString = "https://api.themoviedb.org/3/movie/\(endpoint)?api_key=\(apiKey)"
        
        guard let url = URL(string: urlString) else {
            print("URL error for this endpoint: \(endpoint)")
            return
        }
        
        print("Fetching \(endpoint) movies")
        
        if let data = try? await URLSession.shared.data(from: url) {
            let decoder = JSONDecoder()
            decoder.keyDecodingStrategy = .convertFromSnakeCase
            
            do {
                let result = try decoder.decode(MovieResponse.self, from: data.0)
                
                switch endpoint {
                case "popular":
                    self.popularMovies = result.results
                case "upcoming":
                    self.upcomingMovies = result.results
                case "top_rated":
                    self.topRatedMovies = result.results
                default:
                    break
                }
                
                print("Fetched \(endpoint) movies")
            } catch {
                print("Decoder error at \(endpoint) movies: \(error)")
            }
        } else {
            print("Error fetching \(endpoint) movies")
        }
    }
    
    
    func fetchMovieDetails(movieId: Int) async {
        let apiKey = getAPIKey()
        let urlString = "https://api.themoviedb.org/3/movie/\(movieId)?api_key=\(apiKey)"
        
        guard let url = URL(string: urlString) else {
            print("URL error for fetchMovieDetails")
            return
        }
        
        print("Fetching movie details for movie ID: \(movieId)")
        
        if let data = try? await URLSession.shared.data(from: url) {
            let decoder = JSONDecoder()
            decoder.keyDecodingStrategy = .convertFromSnakeCase
            
            do {
                let result = try decoder.decode(Movie.self, from: data.0)
                self.movieDetail = result // updating our property here
                print("Fetched movie details: \(result)")
            } catch {
                print("Decoding error at movie details: \(error)")
            }
        } else {
            print("Error fetching movie details")
        }
    }
    
    func fetchMoviesByGenres(genreIds: [Int]) async {
        let apiKey = getAPIKey()
        // Join genre IDs with commas to pass to the API
        let genreQuery = genreIds.map { String($0) }.joined(separator: ",")
        let urlString = "https://api.themoviedb.org/3/discover/movie?api_key=\(apiKey)&with_genres=\(genreQuery)"
        
        guard let url = URL(string: urlString) else {
            print("URL error for fetchMoviesByGenres")
            return
        }
        
        print("Fetching movies for genres: \(genreQuery)")
        
        if let data = try? await URLSession.shared.data(from: url) {
            let decoder = JSONDecoder()
            decoder.keyDecodingStrategy = .convertFromSnakeCase
            
            do {
                let result = try decoder.decode(MovieResponse.self, from: data.0)
                // Once movies are fetched, update the movie list
                self.movieRecList = result.results
                //print("Fetched movies: \(result.results.map { $0.title })")
            } catch {
                print("Decoding error at fetchMoviesByGenres: \(error)")
            }
        } else {
            print("Error fetching movies")
        }
    }
    
    
    func fetchMovieCredits(movieId: Int) async {
        let apiKey = getAPIKey()
        let urlString = "https://api.themoviedb.org/3/movie/\(movieId)/credits?api_key=\(apiKey)"
        
        guard let url = URL(string: urlString) else {
            print("URL error for movie credits")
            return
        }
        
        print("Fetching movie credits for movie ID: \(movieId)")
        
        if let data = try? await URLSession.shared.data(from: url) {
            let decoder = JSONDecoder()
            decoder.keyDecodingStrategy = .convertFromSnakeCase
            
            do {
                let result = try decoder.decode(Credits.self, from: data.0)
                self.movieDetail?.cast = result.cast
                self.movieDetail?.crew = result.crew
                print("Fetched movie credits: \(result)")
            } catch {
                print("Decoding error for movie credits: \(error)")
            }
        } else {
            print("Error fetching movie credits")
        }
    }
    
    
    func fetchFullMovieDetails(movieId: Int) async {
        await fetchMovieDetails(movieId: movieId)
        await fetchMovieCredits(movieId: movieId)
    }
    
    
    func searchMovies(query: String) {
        // info.plist
        let apiKey = getAPIKey()
        
        guard let url = URL(string: "https://api.themoviedb.org/3/search/movie?include_adult=false&language=en-US&page=1&api_key=\(apiKey)&query=\(query)") else { return }
        //Debugging
        //print("Fetching movies for query: \(query)")
        
        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        
        // network requesting
        URLSession.shared.dataTask(with: url) { data, response, error in
            guard let data = data, error == nil else { return }
            
            do {
                let movieResponse = try decoder.decode(MovieResponse.self, from: data)
                DispatchQueue.main.async {
                    // for ui updates
                    self.searchResults = movieResponse.results
                }
            } catch {
                print("Decoding error: \(error)")
            }
        }.resume()
        
        //Debugging
        //print("search Completed")
    }
}

struct MovieResponse: Decodable {
    let results: [Movie]
}


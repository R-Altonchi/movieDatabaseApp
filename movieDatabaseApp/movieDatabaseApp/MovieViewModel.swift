//
//  movieManager.swift
//  movieDatabaseApp
//
//  Created by Nicole Chiu on 2025-02-18.
//
//  API setup: www.youtube.com/watch?v=ERr0GXqILgc

import Foundation


// published is used to mark property as observable?

class MovieViewModel: ObservableObject {
    @Published var popularMovies: [Movie] = []
    @Published var upcomingMovies: [Movie] = []
    @Published var topRatedMovies: [Movie] = []
    @Published var searchResults: [Movie] = []
    @Published var searchQuery: String = ""
    static let shared = MovieViewModel()
    
    init(){
        
        fetchMovies(endpoint: "popular")
        fetchMovies(endpoint: "upcoming")
        fetchMovies(endpoint: "top_rated")
    }
    
    private func getAPIKey() -> String {
        guard let apiKey = Bundle.main.infoDictionary?["TMDB_API_KEY"] as? String else {
            fatalError("api not found check info.plist")
        }
        return apiKey
    }
    
    func fetchMovies(endpoint: String) {
        // info.plist
        let apiKey = getAPIKey()
        
        guard let url = URL(string: "https://api.themoviedb.org/3/movie/\(endpoint)?api_key=\(apiKey)") else { return }
        
        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        
        // network requesting
        URLSession.shared.dataTask(with: url) { data, response, error in
            guard let data = data, error == nil else { return }
            
            do {
                let movieResponse = try decoder.decode(MovieResponse.self, from: data)
                DispatchQueue.main.async {
                    // for ui updates
                    if endpoint == "popular" {
                        self.popularMovies = movieResponse.results
                    } else if endpoint == "upcoming" {
                        self.upcomingMovies = movieResponse.results
                    }
                    else if endpoint == "top_rated"{
                        self.topRatedMovies = movieResponse.results
                    }
                }
            } catch {
                print("Decoding error: \(error)")
            }
        }.resume()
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
    func fetchMovieDetails(movieId: Int, completion: @escaping (Movie?) -> Void) {
        // info.plist
        let apiKey = getAPIKey()
        
        guard let url = URL(string: "https://api.themoviedb.org/3/movie/\(movieId)?api_key=\(apiKey)") else {
            completion(nil)
            return
        }
        
        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            guard let data = data, error == nil else {
                completion(nil)
                return
            }
            
            do {
                let movie = try decoder.decode(Movie.self, from: data)
                DispatchQueue.main.async {
                    completion(movie)
                }
            } catch {
                print("Failed to fetch movie details: \(error)")
                completion(nil)
            }
        }.resume()
    }
    func toggleWatchedStatus(for movie: Movie) {
        var watchedMovies = getWatchedMovies()
        if watchedMovies.contains(movie.id) {
            watchedMovies.removeAll { $0 == movie.id }
        } else {
            watchedMovies.append(movie.id)
        }
        UserDefaults.standard.set(watchedMovies, forKey: "watchedMovies")
    }
    
    // Retrieve list of watched movie IDs from UserDefaults
    func getWatchedMovies() -> [Int] {
        return UserDefaults.standard.array(forKey: "watchedMovies") as? [Int] ?? []
    }
}

struct MovieResponse: Decodable {
    let results: [Movie]
}

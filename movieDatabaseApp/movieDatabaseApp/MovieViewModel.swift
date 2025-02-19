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
}

struct MovieResponse: Decodable {
    let results: [Movie]
}

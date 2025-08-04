//
//  MovieViewModel.swift
//  CineExploreApp
//
//  Created by Student on 4/27/24.
//

import SwiftUI

class MovieViewModel: ObservableObject {
    
    @Published var popularMovies: [Movie]?
    @Published var topRatedMovies: [Movie]?
    @Published var inTheatersMovies: [Movie]?

    // Method for fetching data based on category
    func fetchData(for category: String) {
        // Base URL for the movie database API
        let baseURL = "https://api.themoviedb.org/3"
        // API key
        let apiKey = "cdb3e4f7066d77eeb1c0f51fbabc34f9"
        
        // Variable to construct the full URL for the request
        var urlString = ""
        
        // Switch statement to set the appropriate URL based on the category
        switch category {
        case "Popular":
            urlString = "\(baseURL)/discover/movie?sort_by=popularity.desc&api_key=\(apiKey)"
        case "Top Rated":
            urlString = "\(baseURL)/movie/top_rated?api_key=\(apiKey)"
        case "In Theaters":
            urlString = "\(baseURL)/movie/now_playing?api_key=\(apiKey)"
        default:
            // Prints an error message if the category is not supported
            print("Category not supported")
            return
        }
        
        // Guard statement to ensure the URL is valid
        guard let url = URL(string: urlString) else {
            // Prints an error message if the URL is invalid
            print("Invalid URL")
            return
        }
        
        // Fetches data from url
        URLSession.shared.dataTask(with: url) { data, response, error in
            // Checks for errors
            if let error = error {
                // Prints the error
                print(error)
                return
            }
            
            // Ensures data is received
            if let data = data {
                do {
                    // Decode the data into a MovieDiscover struct
                    let discover = try JSONDecoder().decode(MovieDiscover.self, from: data)
                    // Dispatches to the main thread to update UI
                    DispatchQueue.main.async {
                        // Assigns fetched data to the appropriate property
                        switch category {
                        case "Popular":
                            self.popularMovies = discover.results
                        case "Top Rated":
                            self.topRatedMovies = discover.results
                        case "In Theaters":
                            self.inTheatersMovies = discover.results
                        default:
                            break
                        }
                    }
                } catch {
                    // Prints decoding error
                    print("Decoding error: \(error)")
                }
            } else {
                // Prints a message if no data is received
                print("No data received")
            }
        }
        .resume() // Resumes the task if it was suspended
    }
}


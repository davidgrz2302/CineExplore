//
//  TVViewModel.swift
//  CineExploreApp
//
//  Created by Student on 4/27/24.
//

import SwiftUI


class TVShowViewModel: ObservableObject {
    @Published var popularShows: [TVShow]?
    @Published var topRatedShows: [TVShow]?
    @Published var airingTodayShows: [TVShow]?

    // Method to fetch data based on category
    func fetchData(for category: String) {
        let baseURL = "https://api.themoviedb.org/3"
        let apiKey = "cdb3e4f7066d77eeb1c0f51fbabc34f9"
        
        var urlString = ""
        
        // Construct URL based on category
        switch category {
        case "Popular":
            urlString = "\(baseURL)/tv/popular?api_key=\(apiKey)"
        case "Top Rated":
            urlString = "\(baseURL)/tv/top_rated?api_key=\(apiKey)"
        case "Airing Today":
            urlString = "\(baseURL)/tv/airing_today?api_key=\(apiKey)"
        default:
            print("Category not supported") // Error for unsupported category
            return
        }
        
        // Validate URL
        guard let url = URL(string: urlString) else {
            print("Invalid URL")
            return
        }
        
        // Network data task
        URLSession.shared.dataTask(with: url) { data, response, error in
            // Handle errors
            if let error = error {
                print(error)
                return
            }
            
            // Handle the response data
            if let data = data {
                do {
                    // Decode the JSON data
                    let discover = try JSONDecoder().decode(TVDiscover.self, from: data)
                    // Update UI on the main thread
                    DispatchQueue.main.async {
                        // Assign the results to the appropriate category
                        switch category {
                        case "Popular":
                            self.popularShows = discover.results
                        case "Top Rated":
                            self.topRatedShows = discover.results
                        case "Airing Today":
                            self.airingTodayShows = discover.results
                        default:
                            break
                        }
                    }
                } catch {
                    print("Decoding error: \(error)") // Print any decoding errors
                }
            } else {
                print("No data received") // Print if no data is received
            }
        }.resume() // Resume the task if it's in a suspended state
    }
}


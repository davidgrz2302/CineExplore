//
//  DisplayedMovies.swift
//  CineExploreApp
//
//  Created by Student on 4/27/24.
//

import SwiftUI
import SDWebImageSwiftUI

struct DisplayedMovies: View {
    @StateObject var viewModel = MovieViewModel()
    // default
    @State private var selectedTab = "In Theaters"

    var body: some View {
        NavigationView {
            VStack {
                // Picker for selecting movie categories
                Picker("Select Category", selection: $selectedTab) {
                    // Option for "In Theaters" category
                    Text("In Theaters").tag("In Theaters")
                    // Option for "Top Rated" category
                    Text("Top Rated").tag("Top Rated")
                    // Option for "Popular" category
                    Text("Popular").tag("Popular")
                }
                .pickerStyle(SegmentedPickerStyle())
                .padding() // Adds padding around the picker

                // ZStack for layering views, with conditional content
                ZStack {
                    // Conditional check to display movies based on the selected category
                    if let movies = selectedTab == "Popular" ? viewModel.popularMovies : (selectedTab == "Top Rated" ? viewModel.topRatedMovies : viewModel.inTheatersMovies) {
                        // List to display movies using the provided data array
                        List(movies) { movie in
                            // Navigation link to provide a clickable movie item that leads to detail view
                            NavigationLink(destination: MovieDetailView(movie: movie)) {
                                HStack(spacing: 15) {
                                    // WebImage to load and display an image from a URL
                                    WebImage(url: URL(string: "https://image.tmdb.org/t/p/w500/\(movie.poster_path)"))
                                        .resizable()
                                        .aspectRatio(contentMode: .fill)
                                        .frame(width: 120)
                                        .cornerRadius(8)

                                    // Vertical stack for movie title and description
                                    VStack(alignment: .leading, spacing: 8) {
                                        // Displays the movie title
                                        Text(movie.title)
                                            .font(.title2)
                                            .fontWeight(.semibold)

                                        // Displays a summary or overview of the movie
                                        Text(movie.overview ?? "")
                                            .lineLimit(4)
                                            .foregroundColor(.gray)

                                        Spacer() // Adds a flexible space that expands to fill any remaining space

                                        // Horizontal stack for the rating display
                                        HStack(spacing: 4) {
                                            // Star icon
                                            Image(systemName: "star.fill")
                                                .resizable()
                                                .frame(width: 12, height: 12)
                                                .foregroundColor(.orange)

                                            // Text displaying the average vote
                                            Text(String(format: "%.1f", movie.vote_average))
                                                .fontWeight(.medium)
                                        }
                                    }
                                }
                                .padding(.vertical)
                            }
                        }
                    } else {
                        // Displayed when data is being fetched
                        Text("Fetching Data")
                            .foregroundColor(.gray)
                    }
                }
            }
            .navigationTitle("Movies") // Sets the title for the navigation bar
            .frame(height: 600) // Sets the height of the view
            .onAppear {
                // Fetch data for each category when the view appears
                viewModel.fetchData(for: "Popular")
                viewModel.fetchData(for: "Top Rated")
                viewModel.fetchData(for: "In Theaters")
            }
        }
    }
}

// Struct for providing a preview of the DisplayedMovies view
struct DisplayedMovies_Previews: PreviewProvider {
    static var previews: some View {
        DisplayedMovies()
    }
}


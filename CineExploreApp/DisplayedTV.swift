//
//  DisplayedTV.swift
//  CineExploreApp
//
//  Created by Student on 4/27/24.
//

import SwiftUI
import SDWebImageSwiftUI

struct DisplayedTVShows: View {
    @StateObject var viewModel = TVShowViewModel()
    // State to keep track of the currently selected tab
    @State private var selectedTab = "Top Rated"

    var body: some View {
        NavigationView {
            VStack {
                // Picker for selecting the category of TV shows
                Picker("Select Category", selection: $selectedTab) {
                    Text("Top Rated").tag("Top Rated")
                    Text("Popular").tag("Popular")
                }
                .pickerStyle(SegmentedPickerStyle())
                .padding()

                // ZStack to layer views
                ZStack {
                    // Conditional check to display TV shows based on selected category
                    if let shows = selectedTab == "Popular" ? viewModel.popularShows : viewModel.topRatedShows {
                        // List to display TV shows
                        List(shows) { show in
                            NavigationLink(destination: TVShowDetailView(show: show)) {
                                HStack(spacing: 15) {
                                    // Image of the show
                                    WebImage(url: URL(string: "https://image.tmdb.org/t/p/w500/\(show.poster_path)"))
                                        .resizable()
                                        .aspectRatio(contentMode: .fill)
                                        .frame(width: 120)
                                        .cornerRadius(8)

                                    // Vertical stack for text details
                                    VStack(alignment: .leading, spacing: 8) {
                                        // Show name
                                        Text(show.name)
                                            .font(.title2)
                                            .fontWeight(.semibold)

                                        // Show overview
                                        Text(show.overview ?? "")
                                            .lineLimit(4)
                                            .foregroundColor(.gray)

                                        Spacer() // Flexible spacing

                                        // Horizontal stack for rating
                                        HStack(spacing: 4) {
                                            Image(systemName: "star.fill")
                                                .resizable()
                                                .frame(width: 12, height: 12)
                                                .foregroundColor(.orange)

                                            // Rating text
                                            Text(String(format: "%.1f", show.vote_average))
                                                .fontWeight(.medium)
                                        }
                                    }
                                }
                                .padding(.vertical)
                            }
                        }

                    } else {
                        Text("Fetching Data")
                            .foregroundColor(.gray)
                    }
                }
            }
            .navigationTitle("TV Shows")
            .frame(height: 600)
            .onAppear {
                // Fetch data when the view appears
                viewModel.fetchData(for: "Popular")
                viewModel.fetchData(for: "Top Rated")
            }
        }
    }
}

// Preview provider for SwiftUI previews
struct DisplayedTVShows_Previews: PreviewProvider {
    static var previews: some View {
        DisplayedTVShows()
    }
}


//
//  ContentView.swift
//  CineExploreApp
//
//  Created by Student on 4/27/24.
//

import SwiftUI
import CoreLocation

struct ContentView: View {
    @StateObject var viewModel = ContentViewModel()
    
    var body: some View {
        // Check if the user is signed in and if the current ID is not empty
        if viewModel.isSignedIn, !viewModel.currentId.isEmpty {
            // TabView to display different tabs for movies, TV shows, nearby theaters, watched movies, and profile
            TabView {
                // DisplayedMovies tab
                DisplayedMovies()
                    .tabItem {
                        Label("Movies", systemImage: "film")
                    }
                // DisplayedTVShows tab
                DisplayedTVShows()
                    .tabItem {
                        Label("TV Shows", systemImage: "tv")
                    }
                // ActualMapView tab
                ActualMapView()
                    .tabItem {
                        Label("Search Theaters", systemImage: "map")
                    }
                // MovieList tab
                MovieList(userId: viewModel.currentId)
                    .tabItem {
                        Label("Watched", systemImage: "pencil")
                    }
                // Profile tab
                Profile()
                    .tabItem {
                        Label("Profile", systemImage: "person.circle")
                    }
            }
        }
        // If the user is not signed in, display the Login view
        else {
            Login()
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}


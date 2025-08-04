//
//  MovieList.swift
//  CineExploreApp
//
//  Created by Student on 4/27/24.
//

import FirebaseFirestoreSwift
import SwiftUI

struct MovieList: View {
    @StateObject var viewModel: MovieListViewModel
    //@StateObject var profileViewModel = ProfileViewModel()
    @FirestoreQuery var items: [MovieItem]  // FirestoreQuery to manage fetching movie items dynamically from Firestore
    @State private var editingItem: MovieItem?  // State to track the currently editing movie item

    init(userId: String) {  
        self._items = FirestoreQuery(  // Initialize the FirestoreQuery
            collectionPath: "users/\(userId)/Movie List"  // Path to the movie list collection in Firestore
        )
        self._viewModel = StateObject(  // Initialize the viewModel as a StateObject
            wrappedValue: MovieListViewModel(userId: userId)  // Pass userId to the viewModel's initializer
        )
    }

    var body: some View {
        NavigationView {
            VStack {
                List(items) { item in  // List to display items fetched from Firestore
                    MovieItemView(viewModel: MovieItemViewModel(), item: item, onEdit: { selectedItem in  // View for each movie item
                        self.editingItem = selectedItem  // Set the editing item when an item is selected for editing
                        viewModel.showingNewMovie = true  // Set showingNewMovie to true to show the new movie sheet
                    })
                    .swipeActions {  // Enable swipe actions for each list item
                        Button("Delete") {  // Swipe button to delete an item
                            viewModel.delete(id: item.id)  // Call delete function on the viewModel
                        }
                        .tint(.red)
                    }
                }
                .listStyle(PlainListStyle())  // Set the list style to plain
            }
            .navigationTitle("Movie List")  
            .toolbar {
                Button {  
                    self.editingItem = nil  // Clear any currently editing item
                    viewModel.showingNewMovie = true
                } label: {
                    Image(systemName: "plus")
                }
            }
            .sheet(isPresented: $viewModel.showingNewMovie, onDismiss: {  // Sheet to show the new movie form
                self.editingItem = nil  // Reset editing item on dismiss
            }) {
                // Determine if we are editing an existing item or adding a new one
                if let editingItem = editingItem {  // Check if there is an editing item
                    NewMovie(movie: editingItem, MoviePresented: $viewModel.showingNewMovie, isEditing: true)  // Pass editing item to NewMovie view
                } else {
                    NewMovie(MoviePresented: $viewModel.showingNewMovie)  // Show NewMovie view for adding new movie
                }
            }
        }
    }
}

struct MovieList_Previews: PreviewProvider {
    static var previews: some View {
        MovieList(userId: "HGBrWanSSIXhnF17nodKiTVf1Yp2")
    }
}


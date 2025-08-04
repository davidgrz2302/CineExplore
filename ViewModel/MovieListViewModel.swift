//
//  MovieListViewModel.swift
//  CineExploreApp
//
//  Created by Student on 4/27/24.
//

import FirebaseFirestore
import Foundation

class MovieListViewModel: ObservableObject {
    @Published var showingNewMovie = false  // A published property to control the display of the new movie form in the UI.
    
    private let userId: String  // Private property to store the user ID
    
    init(userId: String) {  // Initializer that takes a user ID.
        self.userId = userId  // Assign the passed user ID to the private property.
    }
    
    func delete(id: String) {  // Function to delete a movie by its ID.
        let database = Firestore.firestore()  // Access the Firestore database.
        
        // Navigate to the specific document in the Firestore collection and delete it.
        database.collection("users")
            .document(userId)  // Access the user's document based on userId.
            .collection("Movie List")  // Navigate to the "Movie List" collection.
            .document(id)  // Specify the document to delete using the movie's ID.
            .delete()  // Execute the delete operation.
    }
}


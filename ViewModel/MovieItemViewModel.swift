//
//  MovieItemViewModel.swift
//  CineExploreApp
//
//  Created by Student on 4/27/24.
//

import FirebaseAuth
import FirebaseFirestore
import Foundation

class MovieItemViewModel: ObservableObject {
    
    func toggleIsDone(item: MovieItem) {  // Define a function to toggle the completion status of a movie item
        guard let userId = Auth.auth().currentUser?.uid else {  // Check if a user is logged in and get their ID
            print("User is not logged in.")  // Log a message if no user is logged in
            return  // Exit the function if no user is logged in
        }
        
        // Reference to the Firestore document of the MovieItem
        let documentRef = Firestore.firestore()  
            .collection("users")  // Access the 'users' collection
            .document(userId)  // Get the document for the current user
            .collection("Movie List")  // Access the 'Movie List' collection within the user's document
            .document(item.id)  // Get the document for the specific movie item
        
        // Toggle the isDone status and update in Firestore
        documentRef.updateData(["isDone": !item.isDone]) { error in  // Update the 'isDone' field to its opposite value
            if let error = error {  // Check if there is an error during the update
                print("Error updating item isDone status: \(error)")  // Log the error
                // Optionally handle the error, e.g., show an alert
            } else {
                print("Successfully updated isDone status.")  // Log a success message
                // Optionally perform other UI updates or notify the user
            }
        }
    }
}


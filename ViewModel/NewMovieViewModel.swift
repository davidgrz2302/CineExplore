//
//  NewMovieViewModel.swift
//  CineExploreApp
//
//  Created by Student on 4/27/24.
//

import FirebaseFirestore
import FirebaseAuth
import Foundation

class NewMovieViewModel: ObservableObject {
    @Published var title: String
    @Published var finishDate: Date
    @Published var showAlert = false

    private var id: String?  // Optional string to store the ID of an existing movie (for updates)
    private let database = Firestore.firestore()  // Initialize Firestore database connection

    init(movie: MovieItem? = nil) {
        if let movie = movie {  // If a movie is passed, use its values to initialize
            self.id = movie.id  // Set the id for updating
            self.title = movie.title  // Set the existing title
            self.finishDate = Date(timeIntervalSince1970: movie.finishDate)  // Convert timestamp to Date object
        } else {
            // Initialize default values for new movie creation
            self.id = nil  // No id as it's a new creation
            self.title = ""  // Empty title for a new entry
            self.finishDate = Date()  // Set finish date to current date
        }
    }

    var canSave: Bool {
        // Ensure the title is not empty and the finish date is not past
        !title.trimmingCharacters(in: .whitespaces).isEmpty && finishDate >= Date()
    }

    func save() {
        guard let userId = Auth.auth().currentUser?.uid else {  // Ensure a user is logged in
            showAlert = true  // Show alert if not logged in
            return
        }

        let newId = UUID().uuidString  // Generate a new unique ID for the movie
        let newItem = MovieItem(id: newId, title: title, finishDate: finishDate.timeIntervalSince1970, createdDate: Date().timeIntervalSince1970, isDone: false)  // Create a new movie item

        database.collection("users").document(userId).collection("Movie List").document(newId).setData(newItem.dictionary()) { error in  // Save the new movie in Firestore
            if let error = error {  // Check for errors
                print("Error saving movie: \(error)")  // Log the error
                self.showAlert = true
            }
        }
    }

    func update(movie: MovieItem?) {  
        guard let movie = movie, let userId = Auth.auth().currentUser?.uid else {  // Check for a valid movie and logged-in user
            showAlert = true
            return
        }

        let docRef = database.collection("users").document(userId).collection("Movie List").document(movie.id)  // Reference to the specific document in Firestore

        let updatedData = [
            "title": title,
            "finishDate": finishDate.timeIntervalSince1970
        ] as [String : Any]  // Data to update

        docRef.setData(updatedData, merge: true) { error in  // Update the document with new data
            if let error = error {  // Check for errors during the update
                print("Error updating movie: \(error)")  // Log the error
                self.showAlert = true  // Show an alert if there's an error
            }
        }
    }
}


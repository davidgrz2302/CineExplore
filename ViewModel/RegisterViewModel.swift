//
//  RegisterViewModel.swift
//  CineExploreApp
//
//  Created by Student on 4/27/24.
//

import FirebaseFirestore // Firebase Firestore for database operations
import FirebaseAuth // Firebase Authentication for user authentication
import Foundation

class RegisterViewModel: ObservableObject {
    @Published var name: String = "" // Published property to store user's name
    @Published var email: String = "" // Published property to store user's email
    @Published var password: String = "" // Published property to store user's password
    
    init () {
        
    }
    
    // Function to register a new user
    func register() {
        guard validate() else {
            return // Validation failed, return without registering
        }
        
        // Create user account with Firebase Authentication
        Auth.auth().createUser(withEmail: email, password: password) { [weak self] result, error in
            guard let userId = result?.user.uid else {
                return // Unable to get user ID, return without further action
            }
            
            self?.saveUserData(id: userId) // Save user data to Firestore database
        }
    }
    
    // Function to save user data to Firestore database
    private func saveUserData(id: String) {
        let newUser = User(id: id, name: name, email: email, joined: Date().timeIntervalSince1970) // Create new user object
        let database = Firestore.firestore() // Firestore database instance
        
        // Save user data to Firestore under 'users' collection with document ID as user ID
        database.collection("users")
            .document(id)
            .setData(newUser.dictionary()) // Convert user object to dictionary and set as document data
    }
    
    // Function to validate user input before registration
    private func validate() -> Bool {
        guard !name.trimmingCharacters(in: .whitespaces).isEmpty,
              !email.trimmingCharacters(in: .whitespaces).isEmpty,
              !password.trimmingCharacters(in: .whitespaces).isEmpty else {
            return false // Name, email, or password is empty, validation failed
        }
        guard email.contains("@") && email.contains(".") else {
            return false // Email format is invalid, validation failed
        }
        
        guard password.count >= 6 else {
            return false // Password length is less than 6 characters, validation failed
        }
        
        return true // All validation checks passed
    }
}


//
//  ContentViewModel.swift
//  CineExploreApp
//
//  Created by Student on 4/27/24.
//

import FirebaseAuth // Firebase Authentication for user authentication
import Foundation // Foundation framework for basic data types and common operations

class ContentViewModel : ObservableObject {
    @Published var currentId: String = "" // Published property to store the current user ID
    private var handler: AuthStateDidChangeListenerHandle? // Handler for observing authentication state changes
    
    // Initializer
    init () {
        // Add observer for authentication state changes
        self.handler = Auth.auth().addStateDidChangeListener { [weak self]_, user in
            DispatchQueue.main.async {
                self?.currentId = user?.uid ?? "" // Update current ID with user's UID if user is signed in
            }
        }
    }
    
    // Computed property to check if user is signed in
    public var isSignedIn: Bool {
        return Auth.auth().currentUser != nil
    }
}

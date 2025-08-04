//
//  LoginViewModel.swift
//  CineExploreApp
//
//  Created by Student on 4/27/24.
//


import FirebaseAuth
import Foundation

class LoginViewModel: ObservableObject {
    @Published var email = "" // User's email input
    @Published var password = "" // User's password input
    @Published var errorMessage = "" // Error message to display for invalid inputs
    
    // Initialize the view model
    init() {
        
    }
    
    // Function to handle user login
    func login() {
        // Validate user input before attempting login
        guard validate() else {
            return
        }
        
        // Sign in using Firebase Authentication with provided email and password
        Auth.auth().signIn(withEmail: email, password: password)
    }
    
    // Function to validate user input
    private func validate() -> Bool {
        errorMessage = ""
        // Check if email and password fields are empty
        guard !email.trimmingCharacters(in: .whitespaces).isEmpty, !password.trimmingCharacters(in: .whitespaces).isEmpty else {
            errorMessage = "Enter a valid email and password"
            return false
        }
        
        // Check if email format is valid
        guard email.contains("@") && email.contains(".") else {
            errorMessage = "Enter a valid email and password"
            return false
        }
        return true
    }
}

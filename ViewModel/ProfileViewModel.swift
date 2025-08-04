//
//  ProfileViewModel.swift
//  CineExploreApp
//
//  Created by Student on 4/27/24.
//

import SwiftUI
import FirebaseAuth
import FirebaseFirestore
import FirebaseStorage

// Define the ViewModel class for the Profile view
class ProfileViewModel: ObservableObject {
    // Published properties to trigger UI updates
    @Published var user: User? = nil  // Current user object
    @Published var profileImage: UIImage?  // Profile image of the user
    
    // Initializer to fetch user data when the view model is created
    init() {
        fetchUser()
    }
    
    // Function to fetch user data from Firestore
    func fetchUser() {
        guard let userId = Auth.auth().currentUser?.uid else {
            // Handle the scenario where no user is logged in
            return
        }
        
        let database = Firestore.firestore()
        // Retrieve user document by ID
        database.collection("users").document(userId).getDocument { [weak self] snapshot, error in
            if let snapshot = snapshot, snapshot.exists, error == nil {
                guard let data = snapshot.data() else { return }
                
                // Update user state on the main thread
                DispatchQueue.main.async {
                    self?.user = User(
                        id: data["id"] as? String ?? "",
                        name: data["name"] as? String ?? "",
                        email: data["email"] as? String ?? "",
                        joined: data["joined"] as? TimeInterval ?? 0
                    )
                    
                    // Fetch profile image if URL exists
                    if let profileImageUrl = data["profileImageUrl"] as? String {
                        self?.fetchProfileImage(url: profileImageUrl)
                    }
                }
            } else {
                // Handle errors or non-existing user data
            }
        }
    }
    
    // Function to fetch the profile image from a URL
    func fetchProfileImage(url: String) {
        if let imageUrl = URL(string: url) {
            URLSession.shared.dataTask(with: imageUrl) { [weak self] data, response, error in
                if let data = data, error == nil {
                    // Set profile image on the main thread
                    DispatchQueue.main.async {
                        self?.profileImage = UIImage(data: data)
                    }
                } else {
                    // Handle potential errors
                }
            }.resume()
        }
    }
    
    // Function to upload a new profile image to Firebase Storage
    func uploadProfileImage(image: UIImage) {
        guard let userId = Auth.auth().currentUser?.uid,
              let imageData = image.jpegData(compressionQuality: 0.5) else {
            // Handle errors when preparing image data
            return
        }
        
        // Reference to storage location for the profile image
        let storageRef = Storage.storage().reference().child("profileImages/\(userId).jpg")
        
        // Upload the image data
        storageRef.putData(imageData, metadata: nil) { [weak self] metadata, error in
            if let uploadError = error {
                // Handle upload errors
                print(uploadError.localizedDescription)
                return
            }
            
            // Retrieve the download URL of the uploaded image
            storageRef.downloadURL { (url, error) in
                if let urlError = error {
                    // Handle errors in obtaining the download URL
                    print(urlError.localizedDescription)
                    return
                }
                
                if let downloadURL = url {
                    // Update the Firestore document with the new image URL
                    let database = Firestore.firestore()
                    database.collection("users").document(userId).updateData(["profileImageUrl": downloadURL.absoluteString])
                    
                    // Update profile image state
                    DispatchQueue.main.async {
                        self?.profileImage = image
                    }
                }
            }
        }
    }

    // Function to handle user logout
    func logOut() {
        do {
            // Attempt to sign out
            try Auth.auth().signOut()
            // Reset user data upon logout
            self.user = nil
            self.profileImage = nil
        } catch {
            // Handle errors during sign out
        }
    }
}


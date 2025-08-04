//
//  Profile.swift
//  CineExploreApp
//
//  Created by Student on 4/27/24.
//

import SwiftUI
import PhotosUI
import FirebaseAuth

struct Profile: View {
    @StateObject var viewModel = ProfileViewModel()
    @State private var showingImagePicker = false
    // State to store the selected image from the image picker
    @State private var inputImage: UIImage?
    
    
    var body: some View {
        NavigationView {
            ZStack {
                // Background image setup
                Image("STRANGERTHINGS")
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .edgesIgnoringSafeArea(.all)
                    .overlay(Color.black.opacity(0.4))
                    .padding(.bottom, 10)

                VStack(spacing: 20) {
                    // Check if user data is available
                    if let user = viewModel.user {
                        // Button to trigger image picker
                        Button(action: {
                            showingImagePicker = true
                        }) {
                            VStack {
                                // Profile header
                                Text("**Profile**")
                                    .foregroundColor(.yellow)
                                    .font(.largeTitle)
                                    .padding(.bottom, 50)
                                
                                // Profile image
                                Image(uiImage: viewModel.profileImage ?? UIImage(systemName: "person.circle")!)
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 125, height: 125)
                                    .clipShape(Circle())
                                    .overlay(Circle().stroke(Color.yellow, lineWidth: 3))
                                    .shadow(radius: 5)
                                
                                // Text label for editing photo
                                Text("Edit Photo")
                                    .font(.caption)
                                    .foregroundColor(.yellow)
                            }
                        }
                        .padding(.top)

                        // Group box for user information
                        GroupBox(label: Text("User Information").bold()) {
                            // Displays user name
                            HStack {
                                Text("Name: ").bold()
                                Spacer()
                                Text(user.name)
                            }
                            Divider()
                            // Displays user email
                            HStack {
                                Text("Email: ").bold()
                                Spacer()
                                Text(user.email)
                            }
                            Divider()
                            // Displays member since date
                            HStack {
                                Text("Member Since: ").bold()
                                Spacer()
                                Text("\(Date(timeIntervalSince1970: user.joined).formatted(date: .abbreviated, time: .shortened))")
                            }
                        }
                        .groupBoxStyle(DefaultGroupBoxStyle())
                        .padding([.horizontal, .bottom])

                        // Log out button
                        Button("Log Out") {
                            viewModel.logOut()
                        }
                        .foregroundColor(.white)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.red)
                        .cornerRadius(10)
                        .padding(.horizontal)
                    } else {
                        // Loading state
                        Text("Loading Profile...")
                            .foregroundColor(.secondary)
                    }
                    Spacer()
                }
                .padding()
            }
            // Trigger for loading the image picker
            .sheet(isPresented: $showingImagePicker, onDismiss: loadImage) {
                ImagePicker(image: $inputImage)
            }
        }
        .onAppear {
            viewModel.fetchUser()
        }
    }
    
    // Function to handle image loading after selection
    func loadImage() {
        guard let inputImage = inputImage else { return }
        viewModel.uploadProfileImage(image: inputImage)
    }
}

// Preview provider for SwiftUI previews
struct Profile_Previews: PreviewProvider {
    static var previews: some View {
        Profile()
    }
}



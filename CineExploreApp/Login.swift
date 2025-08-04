//
//  Login.swift
//  CineExploreApp
//
//  Created by Student on 4/27/24.
//

import SwiftUI

struct Login: View {
    @StateObject var ViewModel = LoginViewModel() 
    
    var body: some View {
        NavigationView {
            ZStack {
                // Background image
                Image("BATMAN")
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .edgesIgnoringSafeArea(.all)
                    .padding(.trailing, 56)
                    .overlay(Color.black.opacity(0.4))
                    

                VStack (spacing: 15) {
                    Spacer()
                    
                    // App title
                    Text("**CineExplore**")
                        .foregroundColor(.yellow)
                        .font(.largeTitle)
                        .padding(.bottom, 50)
                    
                    // Email text field
                    TextField("Email", text: $ViewModel.email) // Bind email input to ViewModel
                        .foregroundColor(.white)
                        .autocapitalization(.none)
                        .autocorrectionDisabled()
                        .padding()
                        .background(Color.white.opacity(0.4))
                        .cornerRadius(10)
                        .padding(.horizontal)
                        .frame(maxWidth: 380)
                    
                    // Password text field
                    SecureField("Password", text: $ViewModel.password) // Bind password input to ViewModel
                        .foregroundColor(.white)
                        .padding()
                        .background(Color.white.opacity(0.4))
                        .cornerRadius(10)
                        .padding(.horizontal)
                        .frame(maxWidth: 380)
                    
                    // Display error message if exists
                    if !ViewModel.errorMessage.isEmpty {
                        Text(ViewModel.errorMessage)
                            .foregroundColor(.red)
                    }

                    // Login button
                    Button("LOGIN") {
                        // Trigger login action
                        ViewModel.login()
                    }
                    .frame(maxWidth: 318)
                    .padding()
                    .background(Color.yellow)
                    .foregroundColor(.black)
                    .cornerRadius(10)
                    
                    Spacer()
                    
                    // Navigation link to registration page
                    VStack {
                        Text("**Don't have an account?**")
                            .foregroundColor(.white)
                        NavigationLink("Create An Account", destination: Register())
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.bottom, 20)
                    .foregroundColor(.yellow)
                }
            }
        }
    }
}

struct Login_Previews: PreviewProvider {
    static var previews: some View {
        Login()
    }
}

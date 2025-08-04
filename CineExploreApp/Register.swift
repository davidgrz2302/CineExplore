//
//  Register.swift
//  CineExploreApp
//
//  Created by Student on 4/27/24.
//

import SwiftUI

struct Register: View {
    @StateObject var ViewModel = RegisterViewModel() // ViewModel for managing registration logic and input
    
    var body: some View {
        NavigationView {
            ZStack {
                Image("SUPERMAN") // Background image
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .edgesIgnoringSafeArea(.all)
                    .padding(.trailing, 55)
                    .overlay(Color.black.opacity(0.7))
                    

                VStack (spacing: 15) {
                    Spacer()

                    // App title
                    Text("**Register**")
                        .foregroundColor(.yellow)
                        .font(.largeTitle)
                        .padding(.bottom, 50)
                    
                    // Name text field
                    TextField("Name", text: $ViewModel.name) // Bind name input to ViewModel
                        .foregroundColor(.white)
                        .autocorrectionDisabled()
                        .padding()
                        .background(Color.white.opacity(0.4))
                        .cornerRadius(10)
                        .padding(.horizontal)
                        .frame(maxWidth: 380)
                    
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

                    // Register button
                    Button("Register Account") {
                        // Trigger registration action
                        ViewModel.register()
                    }
                    .frame(maxWidth: 318)
                    .padding()
                    .background(Color.yellow)
                    .foregroundColor(.black)
                    .cornerRadius(10)
                    
                    Spacer()
                    
                    
                    
                }
            }
        }
    }
}

struct Register_Previews: PreviewProvider {
    static var previews: some View {
        Register()
    }
}

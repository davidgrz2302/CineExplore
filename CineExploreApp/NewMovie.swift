//
//  NewMovie.swift
//  CineExploreApp
//
//  Created by Student on 4/27/24.
//

import SwiftUI

struct NewMovie: View {
    @ObservedObject var ViewModel: NewMovieViewModel
    @Binding var MoviePresented: Bool  
    var movie: MovieItem? = nil  // Optional movie item, used for editing existing movies
    var isEditing: Bool = false  // Boolean flag to indicate whether the view is in editing mode

    init(movie: MovieItem? = nil, MoviePresented: Binding<Bool>, isEditing: Bool = false) {
        self.movie = movie  // Initialize the optional movie item
        self._MoviePresented = MoviePresented  // Initialize the binding for presentation state
        self.isEditing = isEditing  // Set the editing state
        _ViewModel = ObservedObject(wrappedValue: NewMovieViewModel(movie: movie))  // Initialize the view model with the movie, if any
    }

    var body: some View {
        NavigationView {
            Form {
                TextField("Movie Title", text: $ViewModel.title)
                Section(header: Text("YOU CAN Update Finish Date Later!").font(.headline)) {  
                    
                    DatePicker("Finish Date", selection: $ViewModel.finishDate)  // Date picker for selecting the finish date
                        .datePickerStyle(GraphicalDatePickerStyle())
                }

                Button("Save") {  // Button to save the new or edited movie
                    if ViewModel.canSave {  // Check if the save conditions are met
                        if isEditing {  // If editing, call the update method
                            ViewModel.update(movie: movie)  // Update the existing movie
                        } else {
                            ViewModel.save()  // Save a new movie
                        }
                        MoviePresented = false  // Dismiss the view after saving
                    } else {
                        ViewModel.showAlert = true  // Show alert if the input is not valid
                    }
                }
                .disabled(!ViewModel.canSave)  // Disable the button if conditions for saving are not met
            }
            .navigationBarTitle(isEditing ? "Edit Movie" : "New Movie", displayMode: .inline)
            .navigationBarItems(leading: Button("Cancel") {
                MoviePresented = false  // Dismiss the view when cancel is tapped
            })
            .alert(isPresented: $ViewModel.showAlert) {  // Alert for showing error messages
                Alert(title: Text("Error"), message: Text("Please enter valid input."))  // Configure the alert with title and message
            }
        }
    }
}

struct NewMovie_Previews: PreviewProvider {
    static var previews: some View {
        NewMovie(MoviePresented: .constant(true))  
    }
}


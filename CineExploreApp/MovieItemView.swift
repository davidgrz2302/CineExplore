//
//  MovieItemView.swift
//  CineExploreApp
//
//  Created by Student on 4/27/24.
//

import SwiftUI

struct MovieItemView: View {
    @ObservedObject var viewModel: MovieItemViewModel
    let item: MovieItem  // Constant to hold the movie item this view represents
    var onEdit: (MovieItem) -> Void  // Closure that defines what to do when an item is edited

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(item.title)  // Display the movie title
                    .font(.body)
                    .bold()
                    .contentShape(Rectangle())  // Define the tappable area shape as rectangle
                    .onTapGesture {  // Add tap gesture recognizer
                        onEdit(item)  // Call onEdit closure with the current item
                    }

                
                VStack(alignment: .leading) {
                    Group {
                        Text("Start Date")  // Label for start date
                            .font(.footnote)

                        Text("\(Date(timeIntervalSince1970: item.createdDate).formatted(date: .abbreviated, time: .shortened))")  // Display the formatted start date
                            .font(.footnote)  
                            .foregroundColor(Color(.secondaryLabel))

                        Text("Finish Date")  // Label for finish date
                            .font(.footnote)

                        Text("\(Date(timeIntervalSince1970: item.finishDate).formatted(date: .abbreviated, time: .shortened))")  // Display the formatted finish date
                            .font(.footnote)
                            .foregroundColor(Color(.secondaryLabel))
                    }
                    .contentShape(Rectangle())  // Define the tappable area shape as rectangle
                    .onTapGesture {  // Add tap gesture recognizer
                        onEdit(item)  // Call onEdit closure with the current item when date info is tapped
                    }
                }
            }
            .contentShape(Rectangle())  // Make the entire left side tappable for editing
            .onTapGesture {  // Add tap gesture recognizer
                onEdit(item)  // Call onEdit closure with the current item when any part of the VStack is tapped
            }

            Spacer()

            // Button to toggle isDone status
            Button(action: {  // Define action for the button
                viewModel.toggleIsDone(item: item)  // Call toggleIsDone on the viewModel with the current item
            }) {
                Image(systemName: item.isDone ? "checkmark.circle.fill" : "circle")  // Display checkmark or circle based on isDone
                    .foregroundColor(item.isDone ? .green : .gray)  // Set color based on isDone status
                    .imageScale(.large)  // Set image scale to large
            }
        }
    }
}


struct MovieItemView_Previews: PreviewProvider {
    static var previews: some View {
        MovieItemView(
            viewModel: MovieItemViewModel(),  
            item: MovieItem(  // Create a sample movie item
                id: "1",
                title: "Movie",
                finishDate: Date().addingTimeInterval(86400 * 7).timeIntervalSince1970,
                createdDate: Date().timeIntervalSince1970,
                isDone: false
            ),
            onEdit: { _ in  // Define a do-nothing closure for edit action
                // Edit action does nothing in previews
            }
        )
    }
}



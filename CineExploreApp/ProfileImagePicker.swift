//
//  ProfileImagePicker.swift
//  CineExploreApp
//
//  Created by Student on 4/27/24.
//

import SwiftUI
import PhotosUI
import UIKit

struct ImagePicker: UIViewControllerRepresentable {
    @Binding var image: UIImage? // allows views to access selected image
    @Environment(\.presentationMode) var presentationMode // accesses the presentation mode to dismiss view controller

    func makeUIViewController(context: Context) -> PHPickerViewController {
        var config = PHPickerConfiguration() // creates new configuration of the photo picker
        config.filter = .images // limit the picker to only show images
        let pickerController = PHPickerViewController(configuration: config) // user interface presented to user allowing them to pick an image
        pickerController.delegate = context.coordinator // manages interactions with picker, handles selected images
        return pickerController // configured picker is presented to user
    }

    func updateUIViewController(_ uiViewController: PHPickerViewController, context: Context) {
        // blank
    }

    // handle picker events
    func makeCoordinator() -> Coordinator {
        Coordinator(self) // update bound image
    }

    // handles events from picker
    class Coordinator: NSObject, PHPickerViewControllerDelegate {
        var parent: ImagePicker

        init(_ parent: ImagePicker) {
            self.parent = parent
        }

        // called when user is finished picking an imagw
        func picker(_ picker: PHPickerViewController, didFinishPicking results: [PHPickerResult]) {
            // retrieves first selected item
            guard let itemProvider = results.first?.itemProvider else {
                parent.presentationMode.wrappedValue.dismiss()
                return
            }

            // if item exists it checks if it can load an image of type UIImage
            if itemProvider.canLoadObject(ofClass: UIImage.self) {
                // attempts to load object as a UIImage
                itemProvider.loadObject(ofClass: UIImage.self) { [weak self] (image, error) in
                    DispatchQueue.main.async {
                        if let image = image as? UIImage {
                            // if successful up the bound image
                            self?.parent.image = image
                        }
                        self?.parent.presentationMode.wrappedValue.dismiss()
                    }
                }
            } else {
                parent.presentationMode.wrappedValue.dismiss()
            }
        }
    }
}


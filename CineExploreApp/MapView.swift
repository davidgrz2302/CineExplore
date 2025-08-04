//
//  MapView.swift
//  CineExploreApp
//
//  Created by Student on 4/28/24.
//

import MapKit
import SwiftUI


struct MapView: UIViewRepresentable {
    @EnvironmentObject var MapData: MapViewModel
    
    // Coordinator to manage interactions between the SwiftUI view and the UIKit map view
    func makeCoordinator() -> Coordinator {
        return Coordinator()
    }
    
    // Creates the MKMapView and configures it based on the context provided
    func makeUIView(context: Context) -> MKMapView {
        let view = MapData.mapView
        view.showsUserLocation = true  // Shows the user's location on the map
        view.delegate = context.coordinator  // Sets the map view's delegate to the coordinator for handling map events
        
        return view
    }
    
    // Required method to update the map view when SwiftUI state changes
    func updateUIView(_ uiView: MKMapView, context: Context) {
        // This function can be used to update the view in response to state changes.
    }
    
    // Coordinator class to handle map-specific delegate methods
    class Coordinator: NSObject, MKMapViewDelegate {
        // Provides a view for each annotation in the map
        func mapView(_ mapView: MKMapView, viewFor annotation: MKAnnotation) -> MKAnnotationView? {
            // Skip the user's location pin
            if annotation.isKind(of: MKUserLocation.self) {
                return nil
            }
            // Customizing the pin for other annotations
            let pinAnnotation = MKPinAnnotationView(annotation: annotation, reuseIdentifier: "PIN_VIEW")
            pinAnnotation.tintColor = .red  // Sets the pin color to red
            pinAnnotation.animatesDrop = true  // Makes the pin drop when added to the map
            pinAnnotation.canShowCallout = true  // Allows showing extra information in a bubble
            
            return pinAnnotation
        }
    }
}


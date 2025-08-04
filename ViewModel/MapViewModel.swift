//
//  MapViewModel.swift
//  CineExploreApp
//
//  Created by Student on 4/28/24.
//


import SwiftUI
import MapKit
import CoreLocation


class MapViewModel: NSObject, ObservableObject, CLLocationManagerDelegate {
    @Published var mapView = MKMapView()  // The map view object
    @Published var region: MKCoordinateRegion!  // Current map region
    
    @Published var permissionDenied = false  // Tracks permission status
    @Published var mapType: MKMapType = .standard  // Current type of map displayed
    
    @Published var searchTxt = ""  // Search text entered by the user
    @Published var places: [Place] = []  // Stores search results
    
    // Toggles between standard and hybrid map types
    func updateMapType() {
        mapType = (mapType == .standard) ? .hybrid : .standard
        mapView.mapType = mapType
    }
    
    // Centers the map on the current region
    func focusLocation() {
        guard let _ = region else {
            return
        }
        
        mapView.setRegion(region, animated: true)
        mapView.setVisibleMapRect(mapView.visibleMapRect, animated: true)
    }
    
    // Performs a search based on the entered query
    func searchQuery() {
        places.removeAll()  // Clears previous results
        let request = MKLocalSearch.Request()
        request.naturalLanguageQuery = searchTxt  // Sets the query text
        
        MKLocalSearch(request: request).start { (response, _) in
            guard let result = response else {
                return
            }
            self.places = result.mapItems.compactMap({ (item) -> Place? in
                return Place(place: item.placemark)  // Converts map items to places
            })
        }
    }
    
    // Selects a place and updates the map to focus on it
    func selectPlace(place: Place) {
        searchTxt = ""
        
        guard let coordinate = place.place.location?.coordinate else {
            return
        }
        let pointAnnotation = MKPointAnnotation()
        pointAnnotation.coordinate = coordinate
        pointAnnotation.title = place.place.name ?? "No Name"
        
        mapView.removeAnnotations(mapView.annotations)
        mapView.addAnnotation(pointAnnotation)
        
        let coordinateRegion = MKCoordinateRegion(center: coordinate, latitudinalMeters: 10000, longitudinalMeters: 10000)
        
        mapView.setRegion(coordinateRegion, animated: true)
        mapView.setVisibleMapRect(mapView.visibleMapRect, animated: true)
    }
    
    // Handles changes in location permissions
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        switch manager.authorizationStatus {
        case .denied:
            permissionDenied.toggle()
        case .notDetermined:
            manager.requestWhenInUseAuthorization()
        case .authorizedWhenInUse:
            manager.requestLocation()
        default:
            ()
        }
    }
    
    // Error handling for location manager
    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        print(error.localizedDescription)
    }
    
    // Updates the map region when new locations are received
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard let location = locations.last else {
            return
        }
        
        self.region = MKCoordinateRegion(center: location.coordinate, latitudinalMeters: 10000, longitudinalMeters: 10000)
        
        self.mapView.setRegion(self.region, animated: true)
        self.mapView.setVisibleMapRect(self.mapView.visibleMapRect, animated: true)
    }
}


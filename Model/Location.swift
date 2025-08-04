//
//  Location.swift
//  CineExploreApp
//
//  Created by Student on 4/28/24.
//

import SwiftUI
import MapKit

struct Place: Identifiable {
    var id = UUID().uuidString
    var place: CLPlacemark // // A placemark containing location details like coordinates and the address.
}

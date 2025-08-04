//
//  CineExploreAppApp.swift
//  CineExploreApp
//
//  Created by Student on 4/27/24.
//

import FirebaseCore
import SwiftUI

@main
struct CineExploreApp: App {
    init() {
        FirebaseApp.configure()
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

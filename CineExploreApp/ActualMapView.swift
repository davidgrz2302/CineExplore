//
//  ActualMapView.swift
//  CineExploreApp
//
//  Created by Student on 4/28/24.
//

import SwiftUI
import CoreLocation

struct ActualMapView: View {
    @StateObject var MapData = MapViewModel()  
    @State var locationManager = CLLocationManager()  // Manages location services

    var body: some View {
        ZStack {
            MapView()  // Inserts the MapView struct as a background layer
                .environmentObject(MapData)  // Provides the MapData environment object
                .ignoresSafeArea(.all, edges: .all)  // Allows the map to extend into the safe area
            
            VStack {
                VStack(spacing: 0) {
                    HStack {
                        Image(systemName: "magnifyingglass")
                            .foregroundColor(.gray)
                        TextField("Search", text: $MapData.searchTxt)  // Search bar
                            .background(Color.white)
                    }
                    .padding(.vertical, 10)
                    .padding(.horizontal)
                    .background(Color.white)

                    // Displaying search results
                    if !MapData.places.isEmpty && MapData.searchTxt != "" {
                        ScrollView {
                            VStack(spacing: 15) {
                                ForEach(MapData.places) { place in
                                    Text(place.place.name ?? "")
                                        .foregroundColor(.black)
                                        .frame(maxWidth: .infinity, alignment: .leading)
                                        .padding(.leading)
                                        .onTapGesture {
                                            MapData.selectPlace(place: place)  // Selects a place when tapped
                                        }
                                    Divider()
                                }
                            }
                            .padding(.top)
                        }
                        .background(Color.white)
                    }
                }
                .padding()

                Spacer()

                VStack {
                    // Button to center the map on the user's location
                    Button(action: MapData.focusLocation, label: {
                        Image(systemName: "location.fill")
                            .font(.title2)
                            .padding(10)
                            .background(Color.primary)
                            .clipShape(Circle())
                    })
                    // Button to switch the map view type
                    Button(action: MapData.updateMapType, label: {
                        Image(systemName: MapData.mapType == .standard ? "network" : "map")
                            .font(.title2)
                            .padding(10)
                            .background(Color.primary)
                            .clipShape(Circle())
                    })
                }
                .frame(maxWidth: .infinity, alignment: .trailing)
                .padding()
            }
        }
        .padding(.bottom, 10)
        .onAppear(perform: {
            locationManager.delegate = MapData  // Sets the delegate of the location manager
            locationManager.requestWhenInUseAuthorization()  // Requests location permission
        })
        .alert(isPresented: $MapData.permissionDenied, content: {  // Alert for permission denial
            Alert(title: Text("Permission Denied"), message: Text("Enable Permission"), dismissButton: .default(Text("Fix in Settings"), action: {
                UIApplication.shared.open(URL(string: UIApplication.openSettingsURLString)!)
            }))
        })
        .onChange(of: MapData.searchTxt, perform: { value in  // Reacts to changes in the search text
            let delay = 0.4  // Delays the search to reduce load
            
            DispatchQueue.main.asyncAfter(deadline: .now() + delay) {
                if value == MapData.searchTxt {
                    self.MapData.searchQuery()  // Performs the search query
                }
            }
        })
    }
}

struct ActualMapView_Previews: PreviewProvider {
    static var previews: some View {
        ActualMapView()
    }
}


//
//  MapView.swift
//  Earthquakes
//
//  Created by Junior Quevedo Gutiérrez  on 17/01/25.
//

import Foundation
import SwiftUI
import MapKit

struct MapView: View {
    let latitude: Double
    let longitude: Double

    @State private var region: MKCoordinateRegion

    init(latitude: Double, longitude: Double) {
        self.latitude = latitude
        self.longitude = longitude
        _region = State(initialValue: MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: latitude, longitude: longitude),
            span: MKCoordinateSpan(latitudeDelta: 1.0, longitudeDelta: 1.0)
        ))
    }

    var body: some View {
        Map(coordinateRegion: $region, annotationItems: [EarthquakeLocation(latitude: latitude, longitude: longitude)]) { location in
            MapAnnotation(coordinate: location.coordinate) {
                EarthquakePinView()
            }
        }
        .frame(height: 250)
        .cornerRadius(12)
        .padding(.horizontal)
    }
}

struct EarthquakeLocation: Identifiable {
    let id = UUID()
    let latitude: Double
    let longitude: Double

    var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }
}

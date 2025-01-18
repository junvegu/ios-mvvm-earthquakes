//
//  EarthquakesDetailView.swift
//  Earthquakes
//
//  Created by Junior Quevedo Gutiérrez  on 16/01/25.
//

import Foundation
import SwiftUI
import MapKit
import Dodada

struct EarthquakeDetailView: View {
    let earthquake: Earthquake
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack {
            MapView(latitude: earthquake.latitude, longitude: earthquake.longitude)

            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    MagnitudeBadge(magnitude: earthquake.magnitude)
                    Text(earthquake.title)
                        .apply(token: .headline, weight: .bold)
                        .foregroundColor(.primary)
                    Spacer()
                }
                Divider()

                Text("\(earthquake.depth, specifier: "%.1f") km of depth")
                    .apply(token: .footNote, weight: .regular)
                Text(earthquake.title)
                    .apply(token: .footNote, weight: .bold)
                    .foregroundColor(.primary)
            }
            .padding()
        }
        .background(Color(.systemBackground))
        .cornerRadius(12)
    }
}


#Preview {
    EarthquakeDetailView(earthquake: .init(
        id: "us7000dher",
        magnitude: 6.2,
        title: "M 6.2 - Offshore Chiapas, Mexico",
        place: "Offshore Chiapas, Mexico",
        timestamp: Date(timeIntervalSince1970: 1618496400), // Mock date
        detailsURL: "https://earthquake.usgs.gov/earthquakes/eventpage/us7000dher",
        status: "reviewed",
        magnitudeType: "Mw",
        latitude: 14.0,
        longitude: -93.0,
        depth: 35.0
    ))
}

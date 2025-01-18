//
//  EarthquakeCardView.swift
//  Earthquakes
//
//  Created by Junior Quevedo Gutiérrez  on 17/01/25.
//

import Foundation
import SwiftUI

struct EarthquakeCardView: View {
    let earthquake: Earthquake
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            
            Text(earthquake.title)
                .apply(token: .headline, weight: .bold)

            Text(earthquake.place)
                .apply(token: .subheadline, weight: .regular)
            Divider()
            Text("\(earthquake.depth, specifier: "%.1f") km of depth")
                .apply(token: .caption1, weight: .light)

            HStack {
                Spacer()
                HStack {
                    MagnitudeBadge(magnitude: earthquake.magnitude)
                    
                    Text("Magnitude")
                        .apply(token: .headline, weight: .bold)
                }

            }
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(.white)
        .cornerRadius(12)
        .shadow(radius:  10)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(
                    MagnitudeCategory(magnitude: earthquake.magnitude).color,
                    lineWidth: 4
                )
                .padding(1)
        )
    }

    private func formattedDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMM d, h:mm a"
        return formatter.string(from: date)
    }
}


#Preview {
    EarthquakeCardView(
        earthquake: .init(
            id: "1",
            magnitude: 1.0, title: "Titulo",
            place: "asdasd",
            timestamp: Date(),
            detailsURL: "asdasdasd",
            status: "Asdasd",
            magnitudeType: "asdasd",
            latitude: 0,
            longitude: 0,
            depth: 100
        )
    )
}

//
//  EarthquakesDetailView.swift
//  Earthquakes
//
//  Created by Junior Quevedo Gutiérrez  on 16/01/25.
//

import Foundation
import SwiftUI

struct EarthquakesDetailView: View {
    @EnvironmentObject var coordinator: NavigationCoordinator

    var body: some View {
        VStack {
            Text("Earthquakes Detail")
                .font(.largeTitle)

            Button("Back to Home") {
                coordinator.pop()
            }
            .buttonStyle(.bordered)
            .padding()
        }
    }
}

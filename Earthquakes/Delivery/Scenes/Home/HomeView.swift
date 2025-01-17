//
//  HomeView.swift
//  Earthquakes
//
//  Created by Junior Quevedo Gutiérrez  on 16/01/25.
//

import Foundation
import Dodada
import Foundation
import SwiftUI

struct Earthquake: Identifiable, Hashable {
    let id: String
    let magnitude: Double
    let location: String
    let date: Date
}

struct HomeView: View {
    @EnvironmentObject var coordinator: NavigationCoordinator // ✅ Now uses @EnvironmentObject
      let earthquakes = [
          Earthquake(id: "1", magnitude: 6.5, location: "California", date: Date()),
          Earthquake(id: "2", magnitude: 5.8, location: "Japan", date: Date()),
          Earthquake(id: "3", magnitude: 7.2, location: "Chile", date: Date())
      ]

      var body: some View {
          VStack {
              Text("Home")
                  .font(.largeTitle)

              List(earthquakes) { earthquake in
                  Button(action: {
                      coordinator.push(.earthquakesDetail, earthquake: earthquake)
                  }) {
                      VStack(alignment: .leading) {
                          Text("\(earthquake.location)")
                              .font(.headline)
                          Text("Magnitude: \(earthquake.magnitude, specifier: "%.1f")")
                              .font(.subheadline)
                      }
                  }
              }

              Button("Go to Profile") {
                  coordinator.push(.profile)
              }
              .buttonStyle(.bordered)
              .padding()

              Button("Logout") {
                  coordinator.updateAuthentication(false)
                  coordinator.replaceStack(with: .login)
              }
              .buttonStyle(.borderedProminent)
              .padding()
          }
      }
}

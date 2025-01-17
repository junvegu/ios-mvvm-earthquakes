//
//  EarthquakesApp.swift
//  Earthquakes
//
//  Created by Junior Quevedo Gutiérrez  on 16/01/25.
//

import SwiftUI

@main
struct EarthquakesApp: App {

    var body: some Scene {
        WindowGroup {
            MainView()
        }.environment(\.colorTheme, EarthquakesTheme())
    }
}

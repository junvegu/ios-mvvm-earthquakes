//
//  AppCoordinator.swift
//  Earthquakes
//
//  Created by Junior Quevedo Gutiérrez  on 16/01/25.
//

import Foundation
import SwiftUI


class NavigationCoordinator: ObservableObject {
    @Published var path = NavigationPath()
    @Published var selectedEarthquake: Earthquake?
    @Published var isAuthenticated: Bool
    
    init() {
        self.isAuthenticated = UserDefaultsManager.shared.isLoggedIn
    }
    
    enum Destination: Hashable {
        case login
        case register
        case home
        case earthquakesDetail
        case profile
    }
    
    func push(_ destination: Destination, earthquake: Earthquake? = nil) {
        if let earthquake = earthquake {
            selectedEarthquake = earthquake
        }
        path.append(destination)
    }
    
    func pop() {
        if !path.isEmpty {
            path.removeLast()
        }
    }
    
    func popToRoot() {
        path = NavigationPath()
    }
    
 
    
    func replaceStack(with destination: Destination) {
            path = NavigationPath() // Clears stack
            DispatchQueue.main.async {
                self.path.append(destination) // Navigates to login after logout
            }
        }

        func updateAuthentication(_ status: Bool) {
            UserDefaultsManager.shared.isLoggedIn = status
            isAuthenticated = status // Triggers the `didSet` logic
        }
}

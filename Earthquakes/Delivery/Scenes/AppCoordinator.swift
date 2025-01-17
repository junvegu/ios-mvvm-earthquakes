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
    @Published var isAuthenticated: Bool
    @Published var selectedEarthquake: Earthquake?
    
    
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
        path = NavigationPath()
        push(destination)
    }
    
    func updateAuthentication(_ status: Bool) {
        UserDefaultsManager.shared.isLoggedIn = status
    }
}

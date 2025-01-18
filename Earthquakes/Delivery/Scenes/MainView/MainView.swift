//
//  MainView.swift
//  Earthquakes
//
//  Created by Junior Quevedo Gutiérrez  on 16/01/25.
//

import Foundation
import SwiftUI
import Dodada

struct MainView: View {
    @StateObject private var coordinator = NavigationCoordinator()

    var body: some View {
        NavigationStack(path: $coordinator.path) {
            Group {
                if coordinator.isAuthenticated {
                    HomeBuilder.makeScreen()
                } else {
                    LoginBuilder.makeLoginScreen()
                }
            }
            .navigationDestination(for: NavigationCoordinator.Destination.self) { destination in
                switch destination {
                case .login:
                    LoginBuilder.makeLoginScreen()
                case .register:
                    RegisterBuilder.makeScreen()
                case .home:
                    HomeBuilder.makeScreen()
                case .earthquakesDetail:
                    EmptyView()
                case .profile:
                    ProfileView()
                }
            }
        }
        .environmentObject(coordinator)
        
        .navigationBarColor(
            backgroundColor: UIColor.white,
            titleColor:  UIColor.init(Color.primary.swiftUIColor),
            backButtonColor: UIColor.white
        ).tint(Color.primary.swiftUIColor)
    }
}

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
            VStack {
                if coordinator.isAuthenticated {
                    HomeView()
                } else {
                    LoginBuilder.makeLoginScreen()
                }
            }
            .navigationDestination(for: NavigationCoordinator.Destination.self) { destination in
                switch destination {
                case .login:
                    LoginBuilder.makeLoginScreen()
                case .register:
                    RegisterView()
                case .home:
                    HomeView()
                case .earthquakesDetail:
                    EarthquakesDetailView()
                case .profile:
                    ProfileView()
                }
            }
        }
        .environmentObject(coordinator)
        .navigationBarColor(
            backgroundColor: UIColor.init(Color.primary.swiftUIColor),
            titleColor: UIColor.white,
            backButtonColor: UIColor.white
        ).tint(.white)


    }
}

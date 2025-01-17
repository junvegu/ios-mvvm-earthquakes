//
//  ProfileView.swift
//  Earthquakes
//
//  Created by Junior Quevedo Gutiérrez  on 16/01/25.
//

import Foundation
import SwiftUI

struct ProfileView: View {
    @EnvironmentObject var coordinator: NavigationCoordinator

    var body: some View {
        VStack {
            Text("Profile")
                .font(.largeTitle)

            Button("Logout") {
                coordinator.updateAuthentication(false)
                coordinator.replaceStack(with: .login)
            }
            .buttonStyle(.borderedProminent)
            .padding()
        }
    }
}

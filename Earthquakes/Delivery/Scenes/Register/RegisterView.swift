//
//  RegisterView.swift
//  Earthquakes
//
//  Created by Junior Quevedo Gutiérrez  on 16/01/25.
//

import Foundation
import SwiftUI
import Dodada

struct RegisterView: View {
    @EnvironmentObject var coordinator: NavigationCoordinator
    @State private var email = ""
    @State private var password = ""

    var body: some View {
        ScrollView {
            VStack (spacing: .small) {
                Text("Keep your data safe")
                    .apply(token: .headline, weight: .regular)
                
                CustomTextField(
                    label: "Name",
                    placeholder: "Sabrina",
                    text: $email,
                    keyboardType: .emailAddress
                )
                CustomTextField(
                    label: "Last Name",
                    placeholder: "Carpenter",
                    text: $email,
                    keyboardType: .default
                )
                
                CustomTextField(
                    label: "Email",
                    placeholder: "sab@carpenter.com",
                    text: $email,
                    keyboardType: .default
                )
                CustomPasswordField(
                    label: "Password",
                    text: $password
                )
                
                Spacer().frame(height: .xxLarge)
                DDDButton("Register") {
                    coordinator.pop()
                }
            }
            .padding()
        }
        .navigationTitle("Register")

        
    }
}

struct RegisterViewPreviews: PreviewProvider {
    static var previews: some View {
        RegisterView()
        
    }
}

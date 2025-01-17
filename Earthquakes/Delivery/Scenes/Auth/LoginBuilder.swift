//
//  LoginBuilder.swift
//  Earthquakes
//
//  Created by Junior Quevedo Gutiérrez  on 16/01/25.
//

import Foundation
import SwiftUI

class LoginBuilder {
    static func makeLoginScreen() -> LoginView {
        return LoginView(viewModel: DependencyManager.shared.provideLoginViewModel())
    }
}

//
//  RegisterBuilder.swift
//  Earthquakes
//
//  Created by Junior Quevedo Gutiérrez  on 17/01/25.
//

import Foundation
import SwiftUI

class RegisterBuilder {
    static func makeScreen() -> RegisterView {
        return RegisterView(viewModel: DependencyManager.shared.provideRegisterViewModel())
    }
}

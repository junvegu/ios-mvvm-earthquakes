//
//  HomeBuilder.swift
//  Earthquakes
//
//  Created by Junior Quevedo Gutiérrez  on 17/01/25.
//

import Foundation
import SwiftUI

class HomeBuilder {
    static func makeScreen() -> HomeView {
        return HomeView(viewModel: DependencyManager.shared.provideHomeViewModel())
    }
}

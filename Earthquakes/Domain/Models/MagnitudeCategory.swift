//
//  MagnitudeCategory.swift
//  Earthquakes
//
//  Created by Junior Quevedo Gutiérrez  on 17/01/25.
//

import Foundation
import SwiftUI

enum MagnitudeCategory {
    case low, moderate, strong, severe

    init(magnitude: Double) {
        switch magnitude {
        case ..<3.0: self = .low
        case 3.0..<5.0: self = .moderate
        case 5.0..<7.0: self = .strong
        default: self = .severe
        }
    }

    var color: Color {
        switch self {
        case .low: return .green
        case .moderate: return .yellow
        case .strong: return .orange
        case .severe: return .red
        }
    }
}

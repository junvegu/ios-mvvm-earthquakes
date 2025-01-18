//
//  MagnitudeBadge.swift
//  Earthquakes
//
//  Created by Junior Quevedo Gutiérrez  on 17/01/25.
//

import Foundation
import SwiftUI
import Dodada
struct MagnitudeBadge: View {
    let magnitude: Double

    var body: some View {
        Text("\(magnitude, specifier: "%.1f")")
            .apply(token: .headline, weight: .bold)
            .padding(.vertical, .xSmall)
            .padding(.horizontal, .small)
            .background(
                MagnitudeCategory(magnitude: magnitude).color
            )
            .foregroundColor(.white)
            .clipShape(RoundedRectangle(cornerRadius: .regularCornerRadius))
    }
}

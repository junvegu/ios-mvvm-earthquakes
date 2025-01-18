//
//  EarthquakesPinView.swift
//  Earthquakes
//
//  Created by Junior Quevedo Gutiérrez  on 17/01/25.
//

import Foundation
import SwiftUI

struct EarthquakePinView: View {
    @State private var animate = false
    
    var body: some View {
        ZStack {
            Circle()
                .fill(Color.red.opacity(0.3))
                .frame(width: 80, height: 80)
                .scaleEffect(animate ? 1.8 : 1)
                .opacity(animate ? 0 : 0.5)
                .animation(Animation.easeOut(duration: 1.5).repeatForever(autoreverses: false), value: animate)

            Circle()
                .fill(Color.red.opacity(0.3))
                .frame(width: 80, height: 80)
                .scaleEffect(animate ? 1.5 : 1)
                .opacity(animate ? 0 : 0.5)
                .animation(Animation.easeOut(duration: 1.5).repeatForever(autoreverses: false).delay(0.5), value: animate)

            Circle()
                .fill(Color.red)
                .frame(width: 20, height: 20)
                .overlay(
                    Image(systemName: "waveform.path.ecg")
                        .foregroundColor(.white)
                        .font(.system(size: 12, weight: .bold))
                )
        }
        .onAppear {
            animate = true
        }
    }
}


#Preview {
    EarthquakePinView()
}

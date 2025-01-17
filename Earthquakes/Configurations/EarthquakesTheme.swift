//
//  EarthquakesTheme.swift
//  Earthquakes
//
//  Created by Junior Quevedo Gutiérrez  on 16/01/25.
//

import Foundation
import Dodada
import SwiftUI

struct EarthquakesTheme: DDDTheme {
    var offBorderRoundButton: CGFloat = .zero
    
    var linkBorderRoundButton: CGFloat = .large
    
    var borderRoundButton: CGFloat = .large
    
    let navigationBackground: Color = Color("Background", bundle: .main)
    
    var tintTabBar: Color = .white
    
    var titleNavigationBar: Color = .white
    
    var tintBarButton: Color = Color("Primary", bundle: .main)
    
    var enabledText: Color = Color("Secondary", bundle: .main)
    
    var disabledText: Color = .secondary400.swiftUIColor
    
    var disabledButton: Color = .secondary100.swiftUIColor
    
    var disabledTextButton: Color = .secondary300.swiftUIColor
    
    var hoverButton: Color = Color("Secondary", bundle: .main)
    
    var defaultButton: Color = Color("Secondary", bundle: .main)
    
    var pressedButton: Color = Color("Primary", bundle: .main)

    var error: Color = .error.swiftUIColor
    
    var info: Color = .info.swiftUIColor
    
    var success: Color = .success.swiftUIColor
    
    var warning: Color = .warning.swiftUIColor
}

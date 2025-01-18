//
//  NavigationBarModifier.swift
//  Earthquakes
//
//  Created by Junior Quevedo Gutiérrez  on 17/01/25.
//

import Foundation
import SwiftUI
import Dodada
struct NavigationBarModifier: ViewModifier {
    init(backgroundColor: UIColor, titleColor: UIColor, backButtonColor: UIColor) {
        let appearance = UINavigationBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = backgroundColor
        let customFont = UIFont(name: "Quicksand-Bold", size: 18) ?? UIFont.systemFont(ofSize: 18, weight: .bold)
        appearance.titleTextAttributes = [.foregroundColor: UIColor.init(Color.primary.swiftUIColor), .font: customFont]
        appearance.largeTitleTextAttributes = [.foregroundColor: UIColor.white, .font: customFont]

        
        let backButtonAppearance = UIBarButtonItemAppearance()
        backButtonAppearance.normal.titleTextAttributes = [.foregroundColor: UIColor.clear] // Hides text
        appearance.backButtonAppearance = backButtonAppearance
        
        
        
        
        UINavigationBar.appearance().standardAppearance = appearance
        UINavigationBar.appearance().scrollEdgeAppearance = appearance
        UINavigationBar.appearance().compactAppearance = appearance
        UINavigationBar.appearance().tintColor = backButtonColor
    }
    
    func body(content: Content) -> some View {
        content
    }
}

extension View {
    func navigationBarColor(backgroundColor: UIColor, titleColor: UIColor, backButtonColor: UIColor) -> some View {
        self.modifier(NavigationBarModifier(backgroundColor: backgroundColor, titleColor: titleColor, backButtonColor: backButtonColor))
    }
}

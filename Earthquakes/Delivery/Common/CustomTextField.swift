//
//  CustomTextField.swift
//  Earthquakes
//
//  Created by Junior Quevedo Gutiérrez  on 16/01/25.
//

import Foundation
import SwiftUI
import Dodada

struct CustomTextField: View {
    let label: String
    let placeholder: String
    @Binding var text: String
    var keyboardType: UIKeyboardType = .default
    var errorMessage: String?
    
    var body: some View {
        VStack(alignment: .leading, spacing: .xSmall) {
            Text(label)
                .apply(token: .caption1, weight: .regular)
            
            TextField(placeholder, text: $text)
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(.small)
                .autocapitalization(.none)
                .keyboardType(keyboardType)
                .apply(token: .callOut, weight: .regular)
            
            if let errorMessage = errorMessage, !errorMessage.isEmpty {
                Text(errorMessage)
                    .foregroundColor(.red)
                    .font(.caption)
                    .padding(.top, 4)
            }
        }
    }
}

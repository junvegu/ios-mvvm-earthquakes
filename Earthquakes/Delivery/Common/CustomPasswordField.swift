//
//  CustomPasswordField.swift
//  Earthquakes
//
//  Created by Junior Quevedo Gutiérrez  on 16/01/25.
//

import Foundation
import SwiftUI
import Dodada

struct CustomPasswordField: View {
    let label: String
    @Binding var text: String
    var errorMessage: String? // ✅ Error message support
    @State private var isPasswordVisible: Bool = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: .xSmall) {
            Text(label)
                .apply(token: .caption1, weight: .regular)
            
            HStack {
                if isPasswordVisible {
                    TextField("••••••••", text: $text)
                } else {
                    SecureField("••••••••", text: $text)
                }
                
                Button(action: {
                    isPasswordVisible.toggle()
                }) {
                    Image(systemName: isPasswordVisible ? "eye.slash.fill" : "eye.fill")
                        .foregroundColor(.gray)
                }
            }
            .apply(token: .callOut, weight: .regular)
            .padding()
            .background(Color(.systemGray6))
            .cornerRadius(.small)
            
            if let errorMessage = errorMessage, !errorMessage.isEmpty {
                Text(errorMessage)
                    .foregroundColor(.red)
                    .font(.caption)
                    .padding(.top, 4)
            }
        }
    }
}

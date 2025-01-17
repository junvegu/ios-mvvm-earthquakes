//
//  PasswordValidator.swift
//  Earthquakes
//
//  Created by Junior Quevedo Gutiérrez  on 16/01/25.
//

import Foundation
import Foundation

struct PasswordValidator {
    static func validate(_ password: String) -> ValidationResult {
        if password.isEmpty {
            return .failure(.init(message: "Password is required."))
        }
        
        if password.count < 6 {
            return .failure(.init(message: "Password must be at least 6 characters long."))
        }

        if !password.contains(where: { $0.isUppercase }) {
            return .failure(.init(message: "Password must contain at least one uppercase letter."))
        }

        if !password.contains(where: { $0.isNumber }) {
            return .failure(.init(message: "Password must contain at least one number."))
        }
        
        return .success(())
    }
}

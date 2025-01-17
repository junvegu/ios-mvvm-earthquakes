//
//  EmailValidator.swift
//  Earthquakes
//
//  Created by Junior Quevedo Gutiérrez  on 16/01/25.
//

import Foundation

struct EmailValidator {
    static func validate(_ email: String) -> ValidationResult {
        let emailRegex = "^[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$"
        let predicate = NSPredicate(format: "SELF MATCHES %@", emailRegex)
        
        if email.isEmpty {
            return .failure(.init(message: "Email is required."))
        }
        
        if !predicate.evaluate(with: email) {
            return .failure(.init(message: "Invalid email format."))
        }
        
        return .success(())
    }
}

//
//  NameValidator.swift
//  Earthquakes
//
//  Created by Junior Quevedo Gutiérrez  on 16/01/25.
//

import Foundation

struct NameValidator {
    static func validate(_ name: String) -> ValidationResult {
        let nameRegex = "^[A-Za-z\\s]+$"
        let predicate = NSPredicate(format: "SELF MATCHES %@", nameRegex)
        
        if name.isEmpty {
            return .failure(.init(message: "Name is required."))
        }
        
        if !predicate.evaluate(with: name) {
            return .failure(.init(message: "Name should contain only letters."))

        }
        
        return .success(())
    }
}

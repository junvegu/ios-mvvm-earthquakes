//
//  EmptyValidation.swift
//  Earthquakes
//
//  Created by Junior Quevedo Gutiérrez  on 17/01/25.
//

import Foundation

struct EmptyValidation {
    static func validate(_ name: String) -> ValidationResult {
        if name.isEmpty {
            return .failure(.init(message: "This field is required."))
        }
        return .success(())
    }
}

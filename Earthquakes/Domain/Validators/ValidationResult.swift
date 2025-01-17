//
//  ValidationResult.swift
//  Earthquakes
//
//  Created by Junior Quevedo Gutiérrez  on 16/01/25.
//

import Foundation
import Combine

typealias ValidationResult = Result<Void, ValidationError>

extension Result where Failure == ValidationError {
    var message: String? {
        switch self {
        case .success:
            return nil
        case .failure(let error):
            return error.localizedDescription
        }
    }
    
    var isValid: Bool {
        switch self {
        case .success:
            return true
        case .failure:
            return false
        }
    }
    
    func mapToVoid() -> ValidationResult {
        return self.map { _ in () }
    }
}

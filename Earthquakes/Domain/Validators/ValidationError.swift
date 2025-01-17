//
//  ValidationError.swift
//  Earthquakes
//
//  Created by Junior Quevedo Gutiérrez  on 16/01/25.
//

import Foundation

struct ValidationError: LocalizedError {
    let message: String
    
    var errorDescription: String? {
        return message
    }
}

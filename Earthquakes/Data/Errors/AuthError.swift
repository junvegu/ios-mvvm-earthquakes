//
//  AuthError.swift
//  Earthquakes
//
//  Created by Junior Quevedo Gutiérrez  on 16/01/25.
//

import Foundation

enum AuthError: Error {
    case userNotFound
    case userAlreadyExists
    case invalidCredentials
    case failedToSaveUser
    case failedToFetchUser
    case unknownError

    var localizedDescription: String {
        switch self {
        case .userNotFound:
            return "User not found. Please check your email."
        case .userAlreadyExists:
            return "A user with this email already exists."
        case .invalidCredentials:
            return "Invalid email or password."
        case .failedToSaveUser:
            return "Failed to save user. Please try again."
        case .failedToFetchUser:
            return "Error retrieving user data."
        case .unknownError:
            return "An unknown error occurred. Please try again later."
        }
    }
}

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

      var asNSError: NSError {
          let errorDomain = "com.jquevedo.acl.earthquakes"

          let (code, message) = self.errorDetails

          return NSError(domain: errorDomain, code: code, userInfo: [NSLocalizedDescriptionKey: message])
      }

      private var errorDetails: (code: Int, message: String) {
          switch self {
          case .userNotFound:
              return (1001, "User not found. Please check your email.")
          case .userAlreadyExists:
              return (1002, "A user with this email already exists.")
          case .invalidCredentials:
              return (1003, "Invalid email or password.")
          case .failedToSaveUser:
              return (1004, "Failed to save user. Please try again.")
          case .failedToFetchUser:
              return (1005, "Error retrieving user data.")
          case .unknownError:
              return (9999, "An unknown error occurred. Please try again later.")
          }
      }
}

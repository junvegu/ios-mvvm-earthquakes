//
//  AuthDataSource.swift
//  Earthquakes
//
//  Created by Junior Quevedo Gutiérrez  on 16/01/25.
//

import Foundation
import KeychainAccess

protocol AuthDataSource {
    func saveUser(_ user: AuthDataRaw) async throws
    func getUser(email: String) async throws -> AuthDataRaw?
}

class AuthLocalDataSource: AuthDataSource {
    
    private let keychainManager: KeychainManager
    
    init(keychainManager: KeychainManager = KeychainManagerDefault(service: "com.acl.earthquakes")) {
        self.keychainManager = keychainManager
    }
    
    func saveUser(_ user: AuthDataRaw) async throws {
        let userData = "\(user.email)|\(user.firstName)|\(user.lastName)|\(user.password)"
        
        do {
            try keychainManager.set(userData, key: user.email)
        } catch {
            throw AuthError.failedToSaveUser
        }
    }
    
    func getUser(email: String) async throws -> AuthDataRaw? {
        do {
            if let userData = try keychainManager.get(email) {
                let userDetails = userData.components(separatedBy: "|")
                if userDetails.count == 4 {
                    return AuthDataRaw(
                        email: userDetails[0],
                        firstName: userDetails[1],
                        lastName: userDetails[2],
                        password: userDetails[3]
                    )
                }
            }
            throw AuthError.userNotFound
        } catch {
            throw AuthError.failedToFetchUser
        }
    }
}

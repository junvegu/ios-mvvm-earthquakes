//
//  AuthRepository.swift
//  Earthquakes
//
//  Created by Junior Quevedo Gutiérrez  on 16/01/25.
//

import Foundation

protocol AuthRepository {
    func register(user: User, password: String) async throws
    func login(email: String, password: String) async throws -> User
}

class AuthRepositoryImpl: AuthRepository {
    
    private let dataSource: AuthDataSource

    init(dataSource: AuthDataSource) {
        self.dataSource = dataSource
    }

    func register(user: User, password: String) async throws {
        do {
            let existingUser = try await dataSource.getUser(email: user.email)
            if existingUser != nil {
                throw AuthError.userAlreadyExists.asNSError
            } else {
                let dataRaw = AuthMapper.mapToData(user, password: password)
                try await dataSource.saveUser(dataRaw)
            }
        } catch AuthError.userNotFound {
            let dataRaw = AuthMapper.mapToData(user, password: password)
            try await dataSource.saveUser(dataRaw)
        }
    }

    func login(email: String, password: String) async throws -> User {
        guard let storedUser = try await dataSource.getUser(email: email) else {
            throw AuthError.userNotFound.asNSError
        }

        guard storedUser.password == password else {
            throw AuthError.invalidCredentials.asNSError
        }

        let user = AuthMapper.mapToDomain(storedUser)

        UserDefaultsManager.shared.isLoggedIn = true
        UserDefaultsManager.shared.userEmail = user.email
        UserDefaultsManager.shared.userName = "\(user.firstName) \(user.lastName)"
        
        return user
    }
}


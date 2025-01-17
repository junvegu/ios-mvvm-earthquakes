//
//  RegisterUseCase.swift
//  Earthquakes
//
//  Created by Junior Quevedo Gutiérrez  on 16/01/25.
//

import Foundation

protocol RegisterUseCase {
    func execute(
        email: String,
        firstName: String,
        lastName: String,
        password: String
    ) async throws
}

class RegisterUseCaseDefault: RegisterUseCase {
    private let repository: AuthRepository
    
    init(repository: AuthRepository) {
        self.repository = repository
    }
    
    func execute(
        email: String,
        firstName: String,
        lastName: String,
        password: String
    ) async throws {
        let user = User(email: email, firstName: firstName, lastName: lastName)
        try await repository.register(user: user, password: password)
    }
}

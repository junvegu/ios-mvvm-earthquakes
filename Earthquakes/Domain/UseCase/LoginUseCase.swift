//
//  AuthUseCase.swift
//  Earthquakes
//
//  Created by Junior Quevedo Gutiérrez  on 16/01/25.
//

import Foundation
import Combine

protocol LoginUseCase {
    func execute(email: String, password: String) -> AnyPublisher<User, Error>
}

class LoginUseCaseDefault: LoginUseCase {
    private let authRepository: AuthRepository

    init(authRepository: AuthRepository) {
        self.authRepository = authRepository
    }

    func execute(email: String, password: String) -> AnyPublisher<User, Error> {
        return Future { promise in
            Task {
                do {
                    let user = try await self.authRepository.login(email: email, password: password)
                    promise(.success(user))
                } catch {
                    promise(.failure(error))
                }
            }
        }
        .eraseToAnyPublisher()
    }
}

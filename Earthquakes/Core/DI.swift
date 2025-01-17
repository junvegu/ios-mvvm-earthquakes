//
//  DI.swift
//  Earthquakes
//
//  Created by Junior Quevedo Gutiérrez  on 16/01/25.
//

import Foundation

class DependencyManager {
    static let shared = DependencyManager() // Singleton instance

    private init() {} // Prevent direct instantiation

    /// Provides `LoginViewModel` with all necessary dependencies.
    func provideLoginViewModel() -> LoginViewModel {
        let repository = provideAuthRepository()
        let loginUseCase = LoginUseCaseDefault(authRepository: repository)
        return LoginViewModel(login: loginUseCase)
    }

    /// Provides `AuthRepository` with the necessary data sources.
    private func provideAuthRepository() -> AuthRepository {
        let localDataSource = provideAuthLocalDataSource()
        return AuthRepositoryImpl(dataSource: localDataSource)
    }

    /// Provides `AuthLocalDataSource` (API Authentication Local)
    private func provideAuthLocalDataSource() -> AuthDataSource {
        return AuthLocalDataSource()
    }
}

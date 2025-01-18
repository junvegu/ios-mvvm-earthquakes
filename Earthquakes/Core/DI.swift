//
//  DI.swift
//  Earthquakes
//
//  Created by Junior Quevedo Gutiérrez  on 16/01/25.
//

import Foundation

final class DependencyManager {
    
    static let shared = DependencyManager() // Singleton instance
    
    private init() {} // Prevent direct instantiation

    // MARK: - Provide ViewModels

    /// Provides `LoginViewModel` with all necessary dependencies.
    func provideLoginViewModel() -> LoginViewModel {
        return LoginViewModel(login: provideLoginUseCase())
    }
    
    /// Provides `RegisterViewModel` with all necessary dependencies.
    func provideRegisterViewModel() -> RegisterViewModel {
        return RegisterViewModel(register: provideRegisterUseCase())
    }
    
    /// Provides `HomeViewModel` for Earthquake list.
    func provideHomeViewModel() -> HomeViewModel {
        return HomeViewModel(getEarthquakesUseCase: provideGetEarthquakesUseCase())
    }
    
    // MARK: - Provide Use Cases

    private lazy var loginUseCase: LoginUseCase = {
        return LoginUseCaseDefault(authRepository: provideAuthRepository())
    }()
    
    private func provideLoginUseCase() -> LoginUseCase {
        return loginUseCase
    }

    private lazy var registerUseCase: RegisterUseCase = {
        return RegisterUseCaseDefault(authRepository: provideAuthRepository())
    }()
    
    private func provideRegisterUseCase() -> RegisterUseCase {
        return registerUseCase
    }

    private lazy var getEarthquakesUseCase: GetEarthquakesUseCase = {
        return GetEarthquakesUseCaseImpl(repository: provideEarthquakeRepository())
    }()

    private func provideGetEarthquakesUseCase() -> GetEarthquakesUseCase {
        return getEarthquakesUseCase
    }

    // MARK: - Provide Repositories

    private lazy var authRepository: AuthRepository = {
        return AuthRepositoryImpl(dataSource: provideAuthLocalDataSource())
    }()

    private func provideAuthRepository() -> AuthRepository {
        return authRepository
    }
    
    private lazy var earthquakeRepository: EarthquakeRepository = {
        return EarthquakeRepositoryImpl(dataSource: provideEarthquakeDataSource())
    }()

    private func provideEarthquakeRepository() -> EarthquakeRepository {
        return earthquakeRepository
    }

    // MARK: - Provide Data Sources

    private lazy var authLocalDataSource: AuthDataSource = {
        return AuthLocalDataSource()
    }()

    private func provideAuthLocalDataSource() -> AuthDataSource {
        return authLocalDataSource
    }
    
    private lazy var earthquakeDataSource: EarthquakeDataSource = {
        return EarthquakeDataSourceImpl(apiClient: provideAPIClient())
    }()

    private func provideEarthquakeDataSource() -> EarthquakeDataSource {
        return earthquakeDataSource
    }

    // MARK: - Provide API Client

    private lazy var apiClient: APIClient = {
        return APIClientImpl.shared
    }()

    private func provideAPIClient() -> APIClient {
        return apiClient
    }
}

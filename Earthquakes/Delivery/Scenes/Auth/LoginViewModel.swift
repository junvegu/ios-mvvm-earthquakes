//
//  LoginViewModel.swift
//  Earthquakes
//
//  Created by Junior Quevedo Gutiérrez  on 16/01/25.
//

import Foundation
import Combine

class LoginViewModel: ObservableObject, ViewModel {
    
    private let login: LoginUseCase
    var coordinator: NavigationCoordinator?  // Injected from View

    init(login: LoginUseCase) {
        self.login = login
    }
    
    final class Input: ObservableObject {
        @Published var email = ""
        @Published var password = ""
        let loginTrigger: AnyPublisher<Void, Never>
        
        init(loginTrigger: AnyPublisher<Void, Never>) {
            self.loginTrigger = loginTrigger
        }
    }
    
    final class Output: ObservableObject {
        @Published var isLoginEnabled = true
        @Published var isLoading = false
        @Published var alert = AlertMessage()
        @Published var emailValidationMessage = ""
        @Published var passwordValidationMessage = ""
    }
    
    func transform(_ input: Input, cancelBag: CancelBag) -> Output {
        let errorTracker = ErrorTracker()
        let activityTracker = ActivityIndicator(false)
        let output = Output()
        
        let emailValidation = Publishers
            .CombineLatest(input.$email, input.loginTrigger)
            .map { $0.0 }
            .map(EmailValidator.validate(_:))
        
        emailValidation
            .asDriver()
            .map { $0.message ?? "" }
            .assign(to: \.emailValidationMessage, on: output)
            .store(in: cancelBag)
        
        
        let passwordValidation = Publishers
            .CombineLatest(input.$password, input.loginTrigger)
            .map { $0.0 }
            .map(EmptyValidation.validate(_:))
        
        passwordValidation
            .asDriver()
            .map { $0.message ?? "" }
            .assign(to: \.passwordValidationMessage, on: output)
            .store(in: cancelBag)
        
        Publishers
            .CombineLatest(emailValidation, passwordValidation)
            .map { $0.0.isValid && $0.1.isValid }
            .assign(to: \.isLoginEnabled, on: output)
            .store(in: cancelBag)
        
        input.loginTrigger
            .delay(for: 0.1, scheduler: RunLoop.main) /// wait for execute and show loading MOCK
            .filter { output.isLoginEnabled }
            .map { _ in
                self.login.execute(email: input.email, password: input.password)
                    .trackError(errorTracker)
                    .trackActivity(activityTracker)
                    .asDriver()
            }
            .switchToLatest()
            .sink(receiveValue: { _ in
                let message = AlertMessage(title: "Login successful",
                                           message: "Hello \(input.email). Welcome to the app!",
                                           isShowing: true)
                output.alert = message
                DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                    self.coordinator?.updateAuthentication(true)
                }
            })
            .store(in: cancelBag)
        
        errorTracker
            .receive(on: RunLoop.main)
            .map { AlertMessage(error: $0) }
            .assign(to: \.alert, on: output)
            .store(in: cancelBag)
        
        activityTracker
            .receive(on: RunLoop.main)
            .assign(to: \.isLoading, on: output)
            .store(in: cancelBag)
        return output
        
    }
    
}

//
//  RegisterViewModel.swift
//  Earthquakes
//
//  Created by Junior Quevedo Gutiérrez  on 17/01/25.
//

import Foundation
import Combine
import SwiftUI

class RegisterViewModel: ObservableObject, ViewModel {
    
    private let register: RegisterUseCase
    
    init(register: RegisterUseCase) {
        self.register = register
    }
    
    final class Input: ObservableObject {
        @Published var email = ""
        @Published var password = ""
        @Published var firstName = ""
        @Published var lastName = ""
        let registerTrigger: AnyPublisher<Void, Never>
        
        init(registerTrigger: AnyPublisher<Void, Never>) {
            self.registerTrigger = registerTrigger
        }
    }
    
    final class Output: ObservableObject {
        @Published var isRegisterEnabled = true
        @Published var isLoading = false
        @Published var alert = AlertMessage()
        @Published var emailValidationMessage = ""
        @Published var passwordValidationMessage = ""
        @Published var nameValidationMessage = ""
    }
    
    func transform(_ input: Input, cancelBag: CancelBag) -> Output {
        let errorTracker = ErrorTracker()
        let activityTracker = ActivityIndicator(false)
        let output = Output()
        
        let emailValidation = Publishers
            .CombineLatest(input.$email, input.registerTrigger)
            .map { $0.0 }
            .map(EmailValidator.validate(_:))
        
        emailValidation
            .asDriver()
            .map { $0.message ?? "" }
            .assign(to: \.emailValidationMessage, on: output)
            .store(in: cancelBag)
        
        let passwordValidation = Publishers
            .CombineLatest(input.$password, input.registerTrigger)
            .map { $0.0 }
            .map(PasswordValidator.validate(_:))
        
        passwordValidation
            .asDriver()
            .map { $0.message ?? "" }
            .assign(to: \.passwordValidationMessage, on: output)
            .store(in: cancelBag)

        let nameValidation = Publishers
            .CombineLatest3(input.$firstName, input.$lastName, input.registerTrigger)
            .map { firstName, lastName, _ in
                return !firstName.isEmpty && !lastName.isEmpty
                ? ValidationResult.success(())
                : ValidationResult.failure(.init(message: "Name fields cannot be empty"))
            }
        
        nameValidation
            .asDriver()
            .map { $0.message ?? "" }
            .assign(to: \.nameValidationMessage, on: output)
            .store(in: cancelBag)

        Publishers
            .CombineLatest3(emailValidation, passwordValidation, nameValidation)
            .map { $0.0.isValid && $0.1.isValid && $0.2.isValid }
            .assign(to: \.isRegisterEnabled, on: output)
            .store(in: cancelBag)
        
        input.registerTrigger
            .delay(for: 0.1, scheduler: RunLoop.main)
            .filter { output.isRegisterEnabled }
            .map { _ in
                let newUser = User(email: input.email, firstName: input.firstName, lastName: input.lastName)
                return self.register.execute(user: newUser, password: input.password)
                    .trackError(errorTracker)
                    .trackActivity(activityTracker)
                    .asDriver()
            }
            .switchToLatest()
            .sink(receiveValue: { _ in
                let message = AlertMessage(
                    title: "Registration successful",
                    message: "Welcome \(input.firstName)! Your account has been created. Now LogIn",
                    isShowing: true
                )
                output.alert = message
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

//
//  LoginView.swift
//  Earthquakes
//
//  Created by Junior Quevedo Gutiérrez  on 16/01/25.
//

import Foundation
import SwiftUI
import Dodada
import Combine

struct LoginView: View {
    final class Triggers: ObservableObject {
        var login = PassthroughSubject<Void, Never>()
    }
    @EnvironmentObject var coordinator: NavigationCoordinator

    @StateObject var viewModel: LoginViewModel
    @StateObject var input: LoginViewModel.Input
    @StateObject var output: LoginViewModel.Output
    @StateObject var cancelBag: CancelBag
    @StateObject var triggers: Triggers
    
    var body: some View {
        VStack(spacing: .medium) {
            Spacer()
            
            WelcomeHeaderView
            
            FormContentView
            
            Spacer()
            
            FooterContentView
            
            Spacer(minLength: .large)
        }
        .padding()
        .alert(isPresented: $output.alert.isShowing) {
            Alert(
                title: Text(output.alert.title),
                message: Text(output.alert.message),
                dismissButton: .default(Text("OK"))
            )
        }
        .onAppear {
            viewModel.coordinator = coordinator 
        }
    }
    
    
    
    var WelcomeHeaderView: some View {
        VStack {
            Image(.imgLogin)
                .resizable()
                .scaledToFit()
                .frame(width: 120, height: 120)
                .foregroundColor(.black)
                .overlay(
                    Circle()
                        .stroke(Color.primary.swiftUIColor, lineWidth: .xxSmall)
                )

            Text("Welcome to Earhtquakes App!")
                .multilineTextAlignment(.center)
                .apply(token: .title1, weight: .bold)
            
            Text("Stay informed about earthquakes")
                .apply(token: .headline, weight: .regular)
        }
    }
    
    
    var FormContentView: some View {
        VStack (spacing: .medium) {
            CustomTextField(
                label: "Email",
                placeholder: "sabrina@example.com",
                text: $input.email,
                keyboardType: .emailAddress,
                errorMessage: output.emailValidationMessage
            )
            .accessibilityIdentifier("userTextField")
            
            CustomPasswordField(
                label: "Password",
                text: $input.password,
                errorMessage: output.passwordValidationMessage
            )
            .accessibilityIdentifier("passwordTextField")
            
            DDDButton("Login") {
                triggers.login.send(())
            }
            .disabled(!output.isLoginEnabled)
            .accessibilityIdentifier("loginButton")
        }
    }
    
    
    var FooterContentView: some View {
        HStack {
            Text("Don’t have an account?")
                .foregroundColor(.gray)
            
            Button(action: {
                coordinator.push(.register)
            }) {
                Text("Register")
                    .foregroundColor(.primary.swiftUIColor)
            }
        }
        .apply(token: .footNote, weight: .bold)
        
    }
    
    
    init(viewModel: LoginViewModel) {
        let cancelBag = CancelBag()
        let triggers = Triggers()
        let input = LoginViewModel.Input(loginTrigger: triggers.login.eraseToAnyPublisher())
        let output = viewModel.transform(input, cancelBag: cancelBag)
        
        self._viewModel = StateObject(wrappedValue: viewModel)
        self._input = StateObject(wrappedValue: input)
        self._output = StateObject(wrappedValue: output)
        self._cancelBag = StateObject(wrappedValue: cancelBag)
        self._triggers = StateObject(wrappedValue: triggers)
    }
}

struct LoginView_Previews: PreviewProvider {
    static var previews: some View {
        LoginView(
            viewModel: DependencyManager.shared.provideLoginViewModel()
        ).environment(\.colorTheme, EarthquakesTheme())
        
    }
}

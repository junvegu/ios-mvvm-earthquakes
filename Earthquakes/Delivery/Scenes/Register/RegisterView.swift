//
//  RegisterView.swift
//  Earthquakes
//
//  Created by Junior Quevedo Gutiérrez  on 16/01/25.
//

import Foundation
import SwiftUI
import Dodada
import Combine

struct RegisterView: View {
    final class Triggers: ObservableObject {
        var register = PassthroughSubject<Void, Never>()
    }
    @EnvironmentObject var coordinator: NavigationCoordinator

    @StateObject var viewModel: RegisterViewModel
    @StateObject var input: RegisterViewModel.Input
    @StateObject var output: RegisterViewModel.Output
    @StateObject var cancelBag: CancelBag
    @StateObject var triggers: Triggers

    var body: some View {
        ScrollView {
            VStack (spacing: .small) {
                Text("Keep your data safe")
                    .apply(token: .headline, weight: .regular)
                
                CustomTextField(
                    label: "Name",
                    placeholder: "Sabrina",
                    text: $input.firstName,
                    errorMessage: output.nameValidationMessage
                )
                CustomTextField(
                    label: "Last Name",
                    placeholder: "Carpenter",
                    text: $input.lastName,
                    errorMessage: output.nameValidationMessage
                )
                
                CustomTextField(
                    label: "Email",
                    placeholder: "sab@carpenter.com",
                    text: $input.email,
                    keyboardType: .emailAddress,
                    errorMessage: output.emailValidationMessage
                )
                CustomPasswordField(
                    label: "Password",
                    text: $input.password,
                    errorMessage: output.passwordValidationMessage
                )
                
                Spacer().frame(height: .xxLarge)
                
                DDDButton("Register") {
                    triggers.register.send(())
                }.disabled(!output.isRegisterEnabled)
            }
            .padding()
        }
        .navigationTitle("Register")
        .navigationBarTitleDisplayMode(.inline)
        .alert(isPresented: $output.alert.isShowing) {
            Alert(
                title: Text(output.alert.title),
                message: Text(output.alert.message),
                dismissButton: .default(Text("OK"))
            )
        }
        
    }
    
    init(viewModel: RegisterViewModel) {
        let cancelBag = CancelBag()
        let triggers = Triggers()
        let input = RegisterViewModel.Input(registerTrigger: triggers.register.eraseToAnyPublisher())
        let output = viewModel.transform(input, cancelBag: cancelBag)
        
        self._viewModel = StateObject(wrappedValue: viewModel)
        self._input = StateObject(wrappedValue: input)
        self._output = StateObject(wrappedValue: output)
        self._cancelBag = StateObject(wrappedValue: cancelBag)
        self._triggers = StateObject(wrappedValue: triggers)
    }
}

struct RegisterViewPreviews: PreviewProvider {
    static var previews: some View {
        RegisterView(
            viewModel: DependencyManager.shared.provideRegisterViewModel()
        ).environment(\.colorTheme, EarthquakesTheme())
        
        
    }
}

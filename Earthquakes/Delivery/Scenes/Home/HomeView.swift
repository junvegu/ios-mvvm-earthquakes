//
//  HomeView.swift
//  Earthquakes
//
//  Created by Junior Quevedo Gutiérrez  on 16/01/25.
//

import Foundation
import Dodada
import SwiftUI
import Combine

struct HomeView: View {
    final class Triggers: ObservableObject {
        var load = PassthroughSubject<Void, Never>()
        var reload = PassthroughSubject<Void, Never>()
        var loadMore = PassthroughSubject<Void, Never>()
        var select = PassthroughSubject<IndexPath, Never>()
    }
    
    @StateObject var viewModel: HomeViewModel
    @StateObject var output: HomeViewModel.Output
    @StateObject var cancelBag: CancelBag
    @StateObject var triggers: Triggers
    @State private var selectedEarthquake: Earthquake?
    @EnvironmentObject var coordinator: NavigationCoordinator

    var body: some View {
        let earthquakes = output.earthquakes.enumerated().map { $0 }

        return LoadingView(isShowing: $output.isLoading, text: .constant("")) {
            VStack {
                DatePickerView(output: output, triggers: triggers)


                List(earthquakes, id: \.element.id) { index, product in
                    Button(action: {
                        selectedEarthquake = product
                    }) {
                       EarthquakeCardView(earthquake: product)
                    }.onAppear {
                        if index == earthquakes.count - 1 {
                            self.triggers.loadMore.send(())
                        }
                    }
                }.refreshable(action: {
                    self.triggers.reload.send(())
                }).listStyle(.plain)

            }
            .navigationTitle("Earthquakes")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        coordinator.updateAuthentication(false)
                    }) {
                        Text("Logout")
                            .apply(token: .callOut)
                    }
                }
            }
        }
        .alert(isPresented: $output.alert.isShowing) {
            Alert(
                title: Text(output.alert.title),
                message: Text(output.alert.message),
                dismissButton: .default(Text("OK"))
            )
        }
        .sheet(item: $selectedEarthquake) { quake in
            EarthquakeDetailView(earthquake: quake)
        }
        .onLoad {
            triggers.load.send(())
        }
    
    }

    private var dateFilters: some View {
        VStack {
            HStack {
                DatePicker(
                    "Start Date",
                    selection: $output.startDate,
                    displayedComponents: .date
                )
                .onChange(of: output.startDate) { oldValue, newValue in
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                                   triggers.reload.send(())
                               }
                }

                DatePicker(
                    "End Date",
                    selection: $output.endDate,
                    displayedComponents: .date
                )
                .onChange(of: output.endDate) { oldValue, newValue in
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                                    triggers.reload.send(())
                                }
                }
            }
            .apply(token: .callOut, weight: .bold)
            .padding()
        }
    }

 
    
    init(viewModel: HomeViewModel) {
        let triggers = Triggers()
        let cancelBag = CancelBag()
        
        let input = HomeViewModel.Input(
            loadTrigger: triggers.load.eraseToAnyPublisher(),
            reloadTrigger: triggers.reload.eraseToAnyPublisher(),
            loadMoreTrigger: triggers.loadMore.eraseToAnyPublisher()
        )
        
        let output = viewModel.transform(input, cancelBag: cancelBag)
        
        self._viewModel = StateObject(wrappedValue: viewModel)
        self._output = StateObject(wrappedValue: output)
        self._cancelBag = StateObject(wrappedValue: cancelBag)
        self._triggers = StateObject(wrappedValue: triggers)
    }
}


#Preview {
    HomeView(viewModel: DependencyManager.shared.provideHomeViewModel())
}

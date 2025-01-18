//
//  EarthquakeViewModel.swift
//  Earthquakes
//
//  Created by Junior Quevedo Gutiérrez  on 17/01/25.
//

import Foundation
import Combine
import SwiftUI
class HomeViewModel: ObservableObject, ViewModel {
    private static let PAGE_SIZE = 20
    private let getEarthquakesUseCase: GetEarthquakesUseCase
    private var cancellables = Set<AnyCancellable>()
    
    init(getEarthquakesUseCase: GetEarthquakesUseCase) {
        self.getEarthquakesUseCase = getEarthquakesUseCase
    }
    
    // MARK: - Input
    struct Input {
        let loadTrigger: AnyPublisher<Void, Never>
        let reloadTrigger: AnyPublisher<Void, Never>
        let loadMoreTrigger: AnyPublisher<Void, Never>
    }
    
    // MARK: - Output
    final class Output: ObservableObject {
        @Published var earthquakes: [Earthquake] = []
        @Published var isLoading = false
        @Published var isReloading = false
        @Published var isLoadingMore = false
        @Published var alert = AlertMessage()
        @Published var isEmpty = false
        @Published var startDate = Calendar.current.date(from: DateComponents(year: 2020, month: 1, day: 1)) ?? .init()
        @Published var endDate = Calendar.current.date(from: DateComponents(year: 2020, month: 1, day: 2)) ?? .init()
    }
    
    // MARK: - Transform Function
    func transform(_ input: Input, cancelBag: CancelBag) -> Output {
        let output = Output()
        
        
        let reloadWithReset = input.reloadTrigger
               .handleEvents(receiveOutput: { _ in
                   output.earthquakes = [] // Reset list
                   output.isEmpty = false
               })
               .eraseToAnyPublisher()
        
        let config = PageFetchConfig(
            initialLoadTrigger: input.loadTrigger,
            reloadTrigger: reloadWithReset,
            loadMoreTrigger: input.loadMoreTrigger
        ) { page in
            
            
            self.getEarthquakesUseCase.execute(
                startDate: output.startDate,
                endDate: output.endDate,
                page: page + 1,
                pageSize: Self.PAGE_SIZE
            )
        }
        
        let (page, error, isLoading, isReloading, isLoadingMore) = fetchPage(config: config).destructured
     
        page
            .map { $0.items }
            .receive(on: DispatchQueue.main)
            .assign(to: \.earthquakes, on: output)
            .store(in: cancelBag)
        
        error
            .receive(on: DispatchQueue.main)
            .map { AlertMessage(error: $0) }
            .assign(to: \.alert, on: output)
            .store(in: cancelBag)
        
        isLoading
            .assign(to: \.isLoading, on: output)
            .store(in: cancelBag)
        
        isReloading
            .assign(to: \.isReloading, on: output)
            .store(in: cancelBag)
        
        isLoadingMore
            .assign(to: \.isLoadingMore, on: output)
            .store(in: cancelBag)
        
        
        return output
    }
}

//
//  GetEarthquakesUseCase.swift
//  Earthquakes
//
//  Created by Junior Quevedo Gutiérrez  on 17/01/25.
//

import Foundation
import Combine

protocol GetEarthquakesUseCase {
    func execute(startDate: Date, endDate: Date, page: Int, pageSize: Int) -> AnyPublisher<PagingInfo<Earthquake>, Error>
}

class GetEarthquakesUseCaseImpl: GetEarthquakesUseCase {
    private let repository: EarthquakeRepository

    init(repository: EarthquakeRepository) {
        self.repository = repository
    }

    func execute(startDate: Date, endDate: Date, page: Int, pageSize: Int) -> AnyPublisher<PagingInfo<Earthquake>, Error> {
        let formattedStartDate = formatDate(startDate)
        let formattedEndDate = formatDate(endDate)

        return repository.getEarthquakes(startDate: formattedStartDate, endDate: formattedEndDate, page: page, pageSize: pageSize)
    }

    private func formatDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        return formatter.string(from: date)
    }
}

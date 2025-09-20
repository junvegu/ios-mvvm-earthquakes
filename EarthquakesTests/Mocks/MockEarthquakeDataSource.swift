//
//  MockEarthquakeDataSource.swift
//  EarthquakesTests
//
//  Created by Junior Quevedo Gutiérrez  on 17/01/25.
//

import Foundation
import XCTest
import Combine
@testable import Earthquakes

// Mock Data Source for Testing
class MockEarthquakeDataSource: EarthquakeDataSource {
    var mockDataRaw: EarthquakeDataRaw?
    var shouldReturnError = false

    func fetchEarthquakes(startDate: String, endDate: String, limit: Int, offset: Int) -> AnyPublisher<EarthquakeDataRaw, Error> {
        if shouldReturnError {
            return Fail(error: URLError(.badServerResponse))
                .eraseToAnyPublisher()
        }
        guard let dataRaw = mockDataRaw else {
            return Fail(error: URLError(.cannotParseResponse))
                .eraseToAnyPublisher()
        }
        return Just(dataRaw)
            .setFailureType(to: Error.self)
            .eraseToAnyPublisher()
    }
}

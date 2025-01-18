//
//  EarthquakeDataSource.swift
//  Earthquakes
//
//  Created by Junior Quevedo Gutiérrez  on 17/01/25.
//

import Foundation
import Combine

protocol EarthquakeDataSource {
    func fetchEarthquakes(startDate: String, endDate: String, limit: Int, offset: Int) -> AnyPublisher<EarthquakeDataRaw, Error>
}

class EarthquakeDataSourceImpl: EarthquakeDataSource {
    private let apiClient: APIClient
    private let baseURL = "https://earthquake.usgs.gov/fdsnws/event/1/query"

    init(apiClient: APIClient) {
        self.apiClient = apiClient
    }

    func fetchEarthquakes(startDate: String, endDate: String, limit: Int, offset: Int) -> AnyPublisher<EarthquakeDataRaw, Error> {
        guard var urlComponents = URLComponents(string: baseURL) else {
            return Fail(error: URLError(.badURL)).eraseToAnyPublisher()
        }

        urlComponents.queryItems = [
            URLQueryItem(name: "format", value: "geojson"),
            URLQueryItem(name: "starttime", value: startDate),
            URLQueryItem(name: "endtime", value: endDate),
            URLQueryItem(name: "limit", value: "\(limit)"),
            URLQueryItem(name: "offset", value: "\(offset)")
        ]

        guard let url = urlComponents.url else {
            return Fail(error: URLError(.badURL)).eraseToAnyPublisher()
        }

        return apiClient.fetch(url: url)
    }
}

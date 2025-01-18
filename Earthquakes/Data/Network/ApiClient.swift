//
//  ApiClient.swift
//  Earthquakes
//
//  Created by Junior Quevedo Gutiérrez  on 17/01/25.
//

import Foundation
import Combine

protocol APIClient {
    func fetch<T: Decodable>(url: URL) -> AnyPublisher<T, Error>
}

class APIClientImpl: APIClient {
    static let shared = APIClientImpl()
    
    private init() {}
    func fetch<T: Decodable>(url: URL) -> AnyPublisher<T, Error> {
        return URLSession.shared.dataTaskPublisher(for: url)
            .map(\.data)
            .decode(type: T.self, decoder: JSONDecoder())
            .receive(on: DispatchQueue.main)
            .eraseToAnyPublisher()
    }
}

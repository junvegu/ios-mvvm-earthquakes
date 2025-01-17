//
//  Observable.swift
//  Earthquakes
//
//  Created by Junior Quevedo Gutiérrez  on 16/01/25.
//

import Foundation
import Combine

extension Publisher {
    public func asObservable() -> AnyPublisher<Output, Error> {
        self.mapError { $0 }
            .eraseToAnyPublisher()
    }
}

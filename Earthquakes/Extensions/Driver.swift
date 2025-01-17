//
//  Driver.swift
//  Earthquakes
//
//  Created by Junior Quevedo Gutiérrez  on 16/01/25.
//

import Foundation
import Combine

extension Publisher {
    /// Shares the subscription and replays the last emitted value to new subscribers.
       ///
       /// - Parameter replay: The number of values to replay to new subscribers (default is 1).
       /// - Returns: A publisher that shares its subscription and replays the latest value.
       func share(replay: Int = 1) -> AnyPublisher<Output, Failure> {
           let subject = CurrentValueSubject<Output?, Failure>(nil) // Stores the last emitted value

           return self
               .handleEvents(receiveOutput: { output in
                   subject.send(output) // Cache the last emitted value
               }, receiveCompletion: { completion in
                   subject.send(completion: completion) // Propagate completion
               })
               .catch { error -> AnyPublisher<Output, Failure> in
                   subject.send(completion: .failure(error)) // Propagate the error
                   return Empty<Output, Failure>().eraseToAnyPublisher() // ✅ Explicit failure type
               }
               .merge(with: subject.compactMap { $0 }) // Merge cached values with new emissions
               .eraseToAnyPublisher()
       }
        /// Converts the publisher into a driver, ensuring events are received on the main thread and ignoring errors.
        ///
        /// - Returns: A publisher that never emits errors and receives events on the main thread.
        func asDriver() -> AnyPublisher<Output, Never> {
            self.catch { _ in Empty() } // Ignore errors
                .receive(on: RunLoop.main) // Receive events on the main thread
                .share(replay: 1) // Share the subscription among multiple subscribers with replay
                .eraseToAnyPublisher() // Erase to AnyPublisher
        }
        
        /// Converts the publisher into a driver, ensuring events are received on the main thread and replacing errors with a default value.
        ///
        /// - Parameter defaultValue: The default value to emit in case of errors.
        /// - Returns: A publisher that never emits errors and receives events on the main thread.
        func asDriver(defaultValue: Output) -> AnyPublisher<Output, Never> {
            self.replaceError(with: defaultValue) // Replace errors with a default value
                .receive(on: RunLoop.main) // Receive events on the main thread
                .share(replay: 1) // Share the subscription among multiple subscribers with replay
                .eraseToAnyPublisher() // Erase to AnyPublisher
        }
}

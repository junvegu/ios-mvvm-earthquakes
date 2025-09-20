//
//  EarthquakeRepositoryTests.swift
//  EarthquakesTests
//
//  Created by Junior Quevedo Gutiérrez  on 17/01/25.
//

import XCTest
import Combine
@testable import Earthquakes


class EarthquakeRepositoryTests: XCTestCase {
    
    private var repository: EarthquakeRepositoryImpl!
    private var mockDataSource: MockEarthquakeDataSource!
    private var cancellables: Set<AnyCancellable> = []

    override func setUp() {
        super.setUp()
        mockDataSource = MockEarthquakeDataSource()
        repository = EarthquakeRepositoryImpl(dataSource: mockDataSource)
    }

    override func tearDown() {
        repository = nil
        mockDataSource = nil
        cancellables.removeAll()
        super.tearDown()
    }

    // MARK: - Test Case
    func test_fetchEarthquakes_ReturnsCorrectData() {
        // Given
        mockDataSource.mockDataRaw = createMockEarthquakeData(count: 1)
        let expectation = expectation(description: "Should return valid earthquake data")

        // When
        repository.getEarthquakes(startDate: "2020-01-01", endDate: "2020-01-02", page: 1, pageSize: 10)
            .sink(receiveCompletion: handleFailure(expectation: expectation),
                  receiveValue: { pagingInfo in
                // Then
                self.assertValidEarthquakeData(pagingInfo: pagingInfo, expectedCount: 1, expectation: expectation)
            })
            .store(in: &cancellables)

        waitForExpectations(timeout: 2)
    }

    func test_fetchEarthquakes_ReturnsError() {
        // Given
        mockDataSource.shouldReturnError = true
        let expectation = expectation(description: "Should return an error")

        // When
        repository.getEarthquakes(startDate: "2020-01-01", endDate: "2020-01-02", page: 1, pageSize: 10)
            .sink(receiveCompletion: { completion in
                // Then
                if case .failure = completion {
                    expectation.fulfill()
                } else {
                    XCTFail("Expected an error but got success")
                }
            }, receiveValue: { _ in
                XCTFail("Expected failure but got success")
            })
            .store(in: &cancellables)

        waitForExpectations(timeout: 2)
    }

    func test_fetchEarthquakes_ReturnsEmptyData() {
        // Given
        mockDataSource.mockDataRaw = createMockEarthquakeData(count: 0)
        let expectation = expectation(description: "Should return empty results")

        // When
        repository.getEarthquakes(startDate: "2020-01-01", endDate: "2020-01-02", page: 1, pageSize: 10)
            .sink(receiveCompletion: handleFailure(expectation: expectation),
                  receiveValue: { pagingInfo in
                // Then
                XCTAssertEqual(pagingInfo.page, 1, "Page number should be correct")
                XCTAssertEqual(pagingInfo.items.count, 0, "Should return an empty list")
                XCTAssertFalse(pagingInfo.hasMorePages, "Should indicate no more pages available")
                expectation.fulfill()
            })
            .store(in: &cancellables)

        waitForExpectations(timeout: 2)
    }

    // MARK: - Helper Methods

    private func createMockEarthquakeData(count: Int) -> EarthquakeDataRaw {
        let features = (0..<count).map { index in
            EarthquakeFeatureRaw(
                type: "Feature",
                properties: EarthquakePropertiesRaw(
                    mag: Double(index) + 4.5,
                    place: "Location \(index)",
                    time: 1700000000000 + (index * 1000),
                    url: "https://test.com/\(index)",
                    status: "reviewed",
                    magType: "Mw",
                    title: "M \(Double(index) + 4.5) - Location \(index)"
                ),
                geometry: EarthquakeGeometryRaw(
                    type: "Point",
                    coordinates: [-118.2437 + Double(index), 34.0522 + Double(index), 10.0]
                ),
                id: "test\(index)"
            )
        }

        return EarthquakeDataRaw(
            type: "FeatureCollection",
            metadata: MetadataRaw(generated: 1737097161000, url: "", title: "", status: 200, api: "1.14.1", count: count),
            features: features,
            bbox: []
        )
    }

    private func handleFailure(expectation: XCTestExpectation) -> ((Subscribers.Completion<Error>) -> Void) {
        return { completion in
            if case .failure(let error) = completion {
                XCTFail("Unexpected failure: \(error)")
            }
        }
    }

    private func assertValidEarthquakeData(pagingInfo: PagingInfo<Earthquake>, expectedCount: Int, expectation: XCTestExpectation) {
        XCTAssertEqual(pagingInfo.page, 1, "Page number should be correct")
        XCTAssertEqual(pagingInfo.items.count, expectedCount, "Should return expected number of earthquakes")
        XCTAssertEqual(pagingInfo.items.first?.id, "test0", "First earthquake ID should match")
        XCTAssertEqual(pagingInfo.items.first?.magnitude, 4.5, "Magnitude should match expected value")
        XCTAssertEqual(pagingInfo.items.first?.place, "Location 0", "Place should match expected location")
        XCTAssertTrue(pagingInfo.hasMorePages, "Should indicate more pages available")
        expectation.fulfill()
    }
}

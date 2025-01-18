//
//  EarthquakeRepository.swift
//  Earthquakes
//
//  Created by Junior Quevedo Gutiérrez  on 17/01/25.
//

import Foundation
import Combine

protocol EarthquakeRepository {
    func getEarthquakes(startDate: String, endDate: String, page: Int, pageSize: Int) -> AnyPublisher<PagingInfo<Earthquake>, Error>
}

class EarthquakeRepositoryImpl: EarthquakeRepository {
    private let dataSource: EarthquakeDataSource

    init(dataSource: EarthquakeDataSource) {
        self.dataSource = dataSource
    }

    func getEarthquakes(startDate: String, endDate: String, page: Int, pageSize: Int) -> AnyPublisher<PagingInfo<Earthquake>, Error> {
        let offset = (page - 1) * pageSize
        
        return dataSource.fetchEarthquakes(startDate: startDate, endDate: endDate, limit: pageSize, offset: offset)
            .map { dataRaw -> PagingInfo<Earthquake> in
                let earthquakes = dataRaw.features.map(EarthquakeMapper.mapToDomain)
                
                let totalItems = dataRaw.metadata?.count ?? 0
                let totalPages = (totalItems / pageSize) + (totalItems % pageSize > 0 ? 1 : 0)
                let hasMorePages = page < totalPages
                
                return PagingInfo(
                    page: page,
                    items: earthquakes,
                    hasMorePages: hasMorePages,
                    totalItems: totalItems,
                    itemsPerPage: pageSize,
                    totalPages: totalPages
                )
            }
            .eraseToAnyPublisher()
    }
}

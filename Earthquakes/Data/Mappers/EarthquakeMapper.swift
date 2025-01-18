//
//  EarthquakeMapper.swift
//  Earthquakes
//
//  Created by Junior Quevedo Gutiérrez  on 17/01/25.
//

import Foundation
import Foundation

struct EarthquakeMapper {
    static func mapToDomain(_ raw: EarthquakeFeatureRaw) -> Earthquake {
        return Earthquake(
            id: raw.id,
            magnitude: raw.properties?.mag ?? 0.0,
            title: raw.properties?.title ?? "",
            place: raw.properties?.place ?? "Unknown location",
            timestamp: Date(timeIntervalSince1970: TimeInterval(raw.properties?.time ?? 0) / 1000),
            detailsURL: raw.properties?.url ?? "",
            status: raw.properties?.status ?? "Unknown",
            magnitudeType: raw.properties?.magType ?? "",
            latitude: raw.geometry?.coordinates?[safe: 1] ?? 0.0,
            longitude: raw.geometry?.coordinates?[safe: 0] ?? 0.0,
            depth: raw.geometry?.coordinates?[safe: 2] ?? 0.0
        )
    }
}

extension Array {
    subscript(safe index: Int) -> Element? {
        return indices.contains(index) ? self[index] : nil
    }
}

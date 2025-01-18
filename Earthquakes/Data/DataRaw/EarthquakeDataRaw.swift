//
//  EarthquakeDataRaw.swift
//  Earthquakes
//
//  Created by Junior Quevedo Gutiérrez  on 17/01/25.
//

import Foundation

struct EarthquakeDataRaw: Codable {
    let type: String?
    let metadata: MetadataRaw?
    let features: [EarthquakeFeatureRaw]
    let bbox: [Double]?
}

struct MetadataRaw: Codable {
    let generated: Int?
    let url: String?
    let title: String?
    let status: Int?
    let api: String?
    let count: Int?
}

struct EarthquakeFeatureRaw: Codable {
    let type: String?
    let properties: EarthquakePropertiesRaw?
    let geometry: EarthquakeGeometryRaw?
    let id: String
}

struct EarthquakePropertiesRaw: Codable {
    let mag: Double?
    let place: String?
    let time: Int?
    let url: String?
    let status: String?
    let magType: String?
    let title: String?
}

struct EarthquakeGeometryRaw: Codable {
    let type: String?
    let coordinates: [Double]?
}

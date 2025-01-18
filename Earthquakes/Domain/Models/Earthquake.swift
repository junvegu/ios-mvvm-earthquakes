//
//  Earthquake.swift
//  Earthquakes
//
//  Created by Junior Quevedo Gutiérrez  on 17/01/25.
//

import Foundation

struct Earthquake: Identifiable, Hashable {
    let id: String
    let magnitude: Double
    let title: String
    let place: String
    let timestamp: Date
    let detailsURL: String
    let status: String
    let magnitudeType: String
    let latitude: Double
    let longitude: Double
    let depth: Double
}

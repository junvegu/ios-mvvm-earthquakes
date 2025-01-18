//
//  KeychainManager.swift
//  Earthquakes
//
//  Created by Junior Quevedo Gutiérrez  on 16/01/25.
//

import Foundation
import KeychainAccess

protocol KeychainManager {
    func set(_ value: String, key: String) throws
    func get(_ key: String) throws -> String?
    func delete(_ key: String) throws
}

class KeychainManagerDefault: KeychainManager {
    static let shared = KeychainManagerDefault()
    private let keychain: Keychain

    init() {
        self.keychain = Keychain(service: "com.jquevedo.acl.earthquakes")
    }

    func set(_ value: String, key: String) throws {
        try keychain.set(value, key: key)
    }

    func get(_ key: String) throws -> String? {
        return try keychain.get(key)
    }

    func delete(_ key: String) throws {
        try keychain.remove(key)
    }
}

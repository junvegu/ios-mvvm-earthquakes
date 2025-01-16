//
//  UserDefaultsManager.swift
//  Earthquakes
//
//  Created by Junior Quevedo Gutiérrez  on 16/01/25.
//

import Foundation

@propertyWrapper
struct UserDefault<T> {
    let key: String
    let defaultValue: T

    var wrappedValue: T {
        get { UserDefaults.standard.object(forKey: key) as? T ?? defaultValue }
        set { UserDefaults.standard.set(newValue, forKey: key) }
    }
}

class UserDefaultsManager {
    static let shared = UserDefaultsManager()

    @UserDefault(key: "isLoggedIn", defaultValue: false)
    var isLoggedIn: Bool

    @UserDefault(key: "userEmail", defaultValue: "")
    var userEmail: String

    @UserDefault(key: "userName", defaultValue: "")
    var userName: String

    func clearSession() {
        isLoggedIn = false
        userEmail = ""
        userName = ""
    }
}

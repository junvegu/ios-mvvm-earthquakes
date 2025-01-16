//
//  AuthMapper.swift
//  Earthquakes
//
//  Created by Junior Quevedo Gutiérrez  on 16/01/25.
//

import Foundation

struct AuthMapper {
    static func mapToDomain(_ dataRaw: AuthDataRaw) -> User {
        return User(
            email: dataRaw.email,
            firstName: dataRaw.firstName,
            lastName: dataRaw.lastName
        )
    }

    static func mapToData(_ model: User, password: String) -> AuthDataRaw {
        return AuthDataRaw(
            email: model.email,
            firstName: model.firstName,
            lastName: model.lastName,
            password: password
        )
    }
}

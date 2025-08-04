//
//  User.swift
//  CineExploreApp
//
//  Created by Student on 4/27/24.
//

import Foundation

struct User: Codable {
    let id: String // user id
    let name: String // user name
    let email: String // user email
    let joined: TimeInterval
}

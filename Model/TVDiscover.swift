//
//  TVDiscover.swift
//  CineExploreApp
//
//  Created by Student on 4/27/24.
//

import Foundation

struct TVDiscover: Decodable {
    let results: [TVShow] // Array of TV objects as received from the API.
}

struct TVShow: Identifiable, Decodable {
    let id: Int
    let name: String
    let overview: String? // shows description
    let poster_path: String // shows poster
    let vote_average: Float
    let first_air_date: String
}

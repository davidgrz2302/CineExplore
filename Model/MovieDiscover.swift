//
//  MovieDiscover.swift
//  CineExploreApp
//
//  Created by Student on 4/27/24.
//

import Foundation

struct MovieDiscover: Decodable {
    let results: [Movie] // Array of Movie objects as received from the API.
}

struct Movie: Identifiable, Decodable {
    let id: Int
    let title: String // movie title
    let overview: String? // description
    let poster_path: String // movies poster
    let vote_average: Float // rating
}

//
//  MovieItem.swift
//  CineExploreApp
//
//  Created by Student on 4/27/24.
//

import Foundation

struct MovieItem: Codable, Identifiable {
    let id: String
    let title: String // title of movie
    let finishDate: TimeInterval // date the item is created
    let createdDate: TimeInterval // date the item is finished
    var isDone: Bool
    
    mutating func setDone(_ state: Bool) {
        isDone = state
    }
    
}

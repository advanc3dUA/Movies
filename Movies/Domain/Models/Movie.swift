//
//  Movie.swift
//  Movies
//
//  Created by Yuriy Gudimov on 05.06.26.
//

import Foundation

struct Movie: Identifiable, Equatable, Codable {
    let id: Int
    let title: String
    let overview: String
    let posterPath: String?
    let releaseDate: String?
    let voteAverage: Double
}

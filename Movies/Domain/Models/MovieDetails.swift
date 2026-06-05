//
//  MovieDetails.swift
//  Movies
//
//  Created by Yuriy Gudimov on 05.06.26.
//

import Foundation

struct MovieDetails: Identifiable, Equatable {
    let id: Int
    let title: String
    let overview: String
    let posterPath: String?
    let backdropPath: String?
    let releaseDate: String?
    let voteAverage: Double
    let runtime: Int?
    let genres: [MovieGenre]
}

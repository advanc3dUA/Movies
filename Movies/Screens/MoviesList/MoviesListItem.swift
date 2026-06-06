//
//  MoviesListItem.swift
//  Movies
//
//  Created by Yuriy Gudimov on 06.06.26.
//

import Foundation

struct MoviesListItem: Identifiable, Equatable {
    let movie: Movie
    let isInWatchList: Bool

    var id: Int {
        movie.id
    }
}

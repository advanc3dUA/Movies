//
//  MovieDetailsViewState.swift
//  Movies
//
//  Created by Yuriy Gudimov on 05.06.26.
//

import Foundation

enum MovieDetailsViewState: Equatable {
    case idle
    case loading
    case loaded(MovieDetails)
    case error(message: String)
}

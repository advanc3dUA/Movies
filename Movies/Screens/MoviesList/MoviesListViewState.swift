//
//  MoviesListViewState.swift
//  Movies
//
//  Created by Yuriy Gudimov on 05.06.26.
//

import Foundation

enum MoviesListViewState: Equatable {
    case idle
    case loading
    case loaded([MoviesListItem])
    case empty
    case error(message: String)
}

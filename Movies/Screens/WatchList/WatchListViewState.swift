//
//  WatchListViewState.swift
//  Movies
//
//  Created by Yuriy Gudimov on 05.06.26.
//

import Foundation

enum WatchListViewState: Equatable {
    case empty
    case loaded([Movie])
}

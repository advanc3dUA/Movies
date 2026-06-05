//
//  AppDependencies.swift
//  Movies
//
//  Created by Yuriy Gudimov on 05.06.26.
//

import Foundation

final class AppDependencies {
    let moviesRepository: MoviesRepositoryProtocol
    let watchListRepository: WatchListRepositoryProtocol
    
    init(moviesRepository: MoviesRepositoryProtocol = TMDBMoviesRepository(), watchListRepository: WatchListRepositoryProtocol = JSONWatchListRepository()) {
        self.moviesRepository = moviesRepository
        self.watchListRepository = watchListRepository
    }
}

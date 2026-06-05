//
//  WatchListRepositoryProtocol.swift
//  Movies
//
//  Created by Yuriy Gudimov on 05.06.26.
//

import Foundation
import Combine

protocol WatchListRepositoryProtocol: AnyObject {
    var watchListPublisher: AnyPublisher<[Movie], Never> { get }
    
    func fetchWatchList() -> [Movie]
    func contains(movieID: Int) -> Bool
    func add(_ movie: Movie) throws
    func remove(movieID: Int) throws
    func toggle(_ movie: Movie) throws
}

//
//  MockWatchListRepository.swift
//  MoviesTests
//
//  Created by Yuriy Gudimov on 06.06.26.
//

import Combine
import Foundation
@testable import Movies

final class MockWatchListRepository: WatchListRepositoryProtocol {
    var watchListPublisher: AnyPublisher<[Movie], Never> {
        subject.eraseToAnyPublisher()
    }

    private let subject: CurrentValueSubject<[Movie], Never>

    private(set) var toggleCallCount = 0
    private(set) var lastToggledMovie: Movie?

    init(initialMovies: [Movie] = []) {
        subject = CurrentValueSubject(initialMovies)
    }

    func fetchWatchList() -> [Movie] {
        subject.value
    }

    func contains(movieID: Int) -> Bool {
        subject.value.contains { $0.id == movieID }
    }

    func add(_ movie: Movie) throws {
        guard !contains(movieID: movie.id) else {
            return
        }

        var updatedMovies = subject.value
        updatedMovies.insert(movie, at: 0)
        subject.send(updatedMovies)
    }

    func remove(movieID: Int) throws {
        var updatedMovies = subject.value
        updatedMovies.removeAll { $0.id == movieID }
        subject.send(updatedMovies)
    }

    func toggle(_ movie: Movie) throws {
        toggleCallCount += 1
        lastToggledMovie = movie

        if contains(movieID: movie.id) {
            try remove(movieID: movie.id)
        } else {
            try add(movie)
        }
    }

    func send(_ movies: [Movie]) {
        subject.send(movies)
    }
}

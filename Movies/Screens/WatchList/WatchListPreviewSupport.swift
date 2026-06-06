//
//  WatchListPreviewSupport.swift
//  Movies
//
//  Created by Yuriy Gudimov on 06.06.26.
//

#if DEBUG
import SwiftUI
import Combine

private final class WatchListPreviewRepository: WatchListRepositoryProtocol {
    private let subject = CurrentValueSubject<[Movie], Never>([
        Movie(
            id: 1,
            title: "Inception",
            overview: "A thief who steals corporate secrets through dream-sharing technology.",
            posterPath: nil,
            releaseDate: "2010-07-16",
            voteAverage: 8.4
        ),
        Movie(
            id: 2,
            title: "Interstellar",
            overview: "A team of explorers travel through a wormhole in space.",
            posterPath: nil,
            releaseDate: "2014-11-07",
            voteAverage: 8.5
        )
    ])

    var watchListPublisher: AnyPublisher<[Movie], Never> {
        subject.eraseToAnyPublisher()
    }

    func fetchWatchList() -> [Movie] {
        subject.value
    }

    func contains(movieID: Int) -> Bool {
        subject.value.contains { $0.id == movieID }
    }

    func add(_ movie: Movie) throws {
        var updated = subject.value
        updated.insert(movie, at: 0)
        subject.send(updated)
    }

    func remove(movieID: Int) throws {
        var updated = subject.value
        updated.removeAll { $0.id == movieID }
        subject.send(updated)
    }

    func toggle(_ movie: Movie) throws {
        if contains(movieID: movie.id) {
            try remove(movieID: movie.id)
        } else {
            try add(movie)
        }
    }
}

@MainActor
enum WatchListPreviewFactory {
    static func makeViewModel() -> WatchListViewModel {
        WatchListViewModel(
            watchListRepository: WatchListPreviewRepository(),
            onMovieSelected: { _ in }
        )
    }
}
#endif

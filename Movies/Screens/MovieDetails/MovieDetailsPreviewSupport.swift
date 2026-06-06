//
//  MovieDetailsPreviewSupport.swift
//  Movies
//
//  Created by Yuriy Gudimov on 06.06.26.
//

#if DEBUG
import SwiftUI
import Combine

private struct MovieDetailsPreviewRepository: MoviesRepositoryProtocol {
    func fetchMovies() async throws -> [Movie] {
        []
    }

    func fetchMovieDetails(id: Int) async throws -> MovieDetails {
        MovieDetails(
            id: id,
            title: "Inception",
            overview: "A thief who steals corporate secrets through dream-sharing technology.",
            posterPath: nil,
            backdropPath: nil,
            releaseDate: "2010-07-16",
            voteAverage: 8.4,
            runtime: 148,
            genres: [
                MovieGenre(id: 1, name: "Sci-Fi"),
                MovieGenre(id: 2, name: "Action")
            ]
        )
    }
}

private final class WatchListPreviewRepository: WatchListRepositoryProtocol {
    private let subject = CurrentValueSubject<[Movie], Never>([])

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
enum MovieDetailsPreviewFactory {
    static func makeViewModel() -> MovieDetailsViewModel {
        MovieDetailsViewModel(
            movieID: 1,
            moviesRepository: MovieDetailsPreviewRepository(),
            watchListRepository: WatchListPreviewRepository()
        )
    }
}
#endif

//
//  MoviesListPreviewSupport.swift
//  Movies
//
//  Created by Yuriy Gudimov on 06.06.26.
//

#if DEBUG
import SwiftUI

private struct MoviesListPreviewRepository: MoviesRepositoryProtocol {
    func fetchMovies() async throws -> [Movie] {
        [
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
        ]
    }

    func fetchMovieDetails(id: Int) async throws -> MovieDetails {
        MovieDetails(
            id: id,
            title: "Preview Movie",
            overview: "Preview details",
            posterPath: nil,
            backdropPath: nil,
            releaseDate: "2024-01-01",
            voteAverage: 8.0,
            runtime: 120,
            genres: []
        )
    }
}

@MainActor
enum MoviesListPreviewFactory {
    static func makeViewModel() -> MoviesListViewModel {
        MoviesListViewModel(
            moviesRepository: MoviesListPreviewRepository(),
            onMovieSelected: { _ in }
        )
    }
}
#endif

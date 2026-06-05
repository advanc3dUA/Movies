//
//  MoviesListView.swift
//  Movies
//
//  Created by Yuriy Gudimov on 05.06.26.
//

import SwiftUI

struct MoviesListView: View {
    @StateObject private var viewModel: MoviesListViewModel
    
    init(viewModel: MoviesListViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }
    
    var body: some View {
        content
            .task {
                await viewModel.loadIfNeeded()
            }
    }
    
    @ViewBuilder
    private var content: some View {
        switch viewModel.state {
        case .idle, .loading:
            ProgressView("Loading movies...")
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            
        case .empty:
            MoviesListEmptyView()
            
        case let .loaded(movies):
            List(movies) { movie in
                Button {
                    viewModel.didSelectMovie(id: movie.id)
                } label: {
                    MoviesListRowView(movie: movie)
                }
                .buttonStyle(.plain)
            }
            
        case let .error(message):
            MoviesListErrorView(
                message: message,
                onRetry: {
                    Task {
                        await viewModel.reload()
                    }
                }
            )
            
        }
    }
}

#if DEBUG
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

#Preview {
    MoviesListView(
        viewModel: MoviesListViewModel(
            moviesRepository: MoviesListPreviewRepository(),
            onMovieSelected: { _ in }
        )
    )
}
#endif

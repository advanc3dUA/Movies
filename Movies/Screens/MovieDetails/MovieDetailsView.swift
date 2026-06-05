//
//  MovieDetailsView.swift
//  Movies
//
//  Created by Yuriy Gudimov on 05.06.26.
//

import SwiftUI
import Combine

struct MovieDetailsView: View {
    @StateObject private var viewModel: MovieDetailsViewModel
    
    init(viewModel: MovieDetailsViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }
    
    var body: some View {
        content
            .task {
                await viewModel.loadIfNeeded()
            }
            .alert(
                "WatchList Error",
                isPresented: Binding(
                    get: { viewModel.watchListErrorMessage != nil },
                    set: {isPresented in
                        if !isPresented {
                            viewModel.dismissWatchListError()
                        }
                    }
                )) {
                    Button("Ok", role: .cancel) {}
                } message: {
                    Text(viewModel.watchListErrorMessage ?? "")
                }
    }
    
    @ViewBuilder
    private var content: some View {
        switch viewModel.state {
        case .idle, .loading:
            ProgressView("Loading details...")
                .frame(maxWidth: .infinity, maxHeight: .infinity)
        
        case let .error(message):
            MovieDetailsErrorView(
                message: message,
                onRetry: {
                    Task {
                        await viewModel.retry()
                    }
                }
            )
        
        case let .loaded(movieDetails):
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    Button {
                        viewModel.toggleWatchList()
                    } label: {
                        Text(viewModel.isInWatchList ? "Remove from WatchList" : "Add to WatchList")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.borderedProminent)
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text(movieDetails.title)
                            .font(.title)
                            .fontWeight(.bold)
                        
                        HStack(spacing: 12) {
                            if let releaseDate = movieDetails.releaseDate, !releaseDate.isEmpty {
                                Text(releaseDate)
                                    .foregroundStyle(.secondary)
                            }
                            
                            Text(String(format: "%.1f", movieDetails.voteAverage))
                                .foregroundStyle(.secondary)
                            
                            if let runtime = movieDetails.runtime {
                                Text("\(runtime) min")
                                    .foregroundStyle(.secondary)
                            }
                        }
                        
                        if !movieDetails.genres.isEmpty {
                            Text(movieDetails.genres.map(\.name).joined(separator: ", "))
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                        
                        Text(movieDetails.overview)
                            .font(.body)
                            .foregroundStyle(.primary)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                }
            }
        }
    }
}

#if DEBUG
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

#Preview {
    MovieDetailsView(
        viewModel: MovieDetailsViewModel(
            movieID: 1,
            moviesRepository: MovieDetailsPreviewRepository(),
            watchListRepository: WatchListPreviewRepository()
        )
    )
}
#endif

//
//  MoviesListViewModel.swift
//  Movies
//
//  Created by Yuriy Gudimov on 05.06.26.
//

import Combine
import Foundation

@MainActor
final class MoviesListViewModel: ObservableObject {
    @Published private(set) var state: MoviesListViewState = .idle

    private let moviesRepository: MoviesRepositoryProtocol
    private let watchListRepository: WatchListRepositoryProtocol
    private let onMovieSelected: (Int) -> Void

    private var movies: [Movie] = []
    private var cancellables = Set<AnyCancellable>()

    init(moviesRepository: MoviesRepositoryProtocol, watchListRepository: WatchListRepositoryProtocol, onMovieSelected: @escaping (Int) -> Void) {
        self.moviesRepository = moviesRepository
        self.watchListRepository = watchListRepository
        self.onMovieSelected = onMovieSelected

        bindWatchList()
    }

    func loadIfNeeded() async {
        guard case .idle = state else {
            return
        }

        await loadMovies()
    }

    func reload() async {
        await loadMovies()
    }

    func didSelectMovie(id: Int) {
        onMovieSelected(id)
    }
    
    func toggleWatchList(for movie: Movie) {
        do {
            try watchListRepository.toggle(movie)
        } catch {
            state = .error(message: "Failed to update WatchList")
        }
    }

    //MARK: - Helpers
    private func loadMovies() async {
        state = .loading

        do {
            let fetchedMovies = try await moviesRepository.fetchMovies()
            movies = fetchedMovies
            updateState()
        } catch {
            state = .error(message: "Failed to load movies")
        }
    }

    private func bindWatchList() {
        watchListRepository.watchListPublisher
            .receive(on: DispatchQueue.main)
            .sink { [weak self] _ in
                self?.updateState()
            }
            .store(in: &cancellables)
    }

    private func updateState() {
        guard !movies.isEmpty else {
            if case .loading = state {
                state = .empty
            }
            return
        }

        let watchListIDs = Set(watchListRepository.fetchWatchList().map(\.id))
        let items = movies.map { movie in
            MoviesListItem(movie: movie, isInWatchList: watchListIDs.contains(movie.id))
        }

        state = .loaded(items)
    }
}

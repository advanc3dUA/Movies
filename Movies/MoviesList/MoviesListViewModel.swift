//
//  MoviesListViewModel.swift
//  Movies
//
//  Created by Yuriy Gudimov on 05.06.26.
//

import Foundation
import Combine

@MainActor
final class MoviesListViewModel: ObservableObject {
    @Published private(set) var state: MoviesListViewState
    
    private let moviesRepository: MoviesRepositoryProtocol
    private let onMovieSelected: (Int) -> Void
    
    init(state: MoviesListViewState = .idle, moviesRepository: MoviesRepositoryProtocol, onMovieSelected: @escaping (Int) -> Void) {
        self.state = state
        self.moviesRepository = moviesRepository
        self.onMovieSelected = onMovieSelected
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
    
    private func loadMovies() async {
        state = .loading
        
        do {
            let movies = try await moviesRepository.fetchMovies()
            
            if movies.isEmpty {
                state = .empty
            } else {
                state = .loaded(movies)
            }
        } catch {
            state = .error(message: "Failed to load movies")
        }
    }
}

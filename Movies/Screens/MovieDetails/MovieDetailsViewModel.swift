//
//  MovieDetailsViewModel.swift
//  Movies
//
//  Created by Yuriy Gudimov on 05.06.26.
//

import Foundation
import Combine

@MainActor
final class MovieDetailsViewModel: ObservableObject {
    @Published private(set) var state: MovieDetailsViewState
    @Published private(set) var isInWatchList: Bool
    @Published var watchListErrorMessage: String?
    
    private let movieID: Int
    private let moviesRepository: MoviesRepositoryProtocol
    private let watchListRepository: WatchListRepositoryProtocol
    private var cancellables: Set<AnyCancellable>
    
    init(
        movieID: Int,
        moviesRepository: MoviesRepositoryProtocol,
        watchListRepository: WatchListRepositoryProtocol
    ) {
        state = .idle
        isInWatchList = false
        watchListErrorMessage = nil
        cancellables = []
        
        self.movieID = movieID
        self.moviesRepository = moviesRepository
        self.watchListRepository = watchListRepository
        
        bindWatchList()
        isInWatchList = watchListRepository.contains(movieID: movieID)
    }
    
    func loadIfNeeded() async {
        guard case .idle = state else {
            return
        }
        
        await loadDetails()
    }
    
    func retry() async {
        await loadDetails()
    }
    
    func toggleWatchList() {
        guard case let .loaded(movieDetails) = state else {
            return
        }
        
        let movie = Movie(
            id: movieDetails.id,
            title: movieDetails.title,
            overview: movieDetails.overview,
            posterPath: movieDetails.posterPath,
            releaseDate: movieDetails.releaseDate,
            voteAverage: movieDetails.voteAverage
        )
        
        do {
            try watchListRepository.toggle(movie)
        } catch {
            watchListErrorMessage = "Failed to update WatchList"
        }
    }
    
    func dismissWatchListError() {
        watchListErrorMessage = nil
    }
    
    //MARK: - Helpers
    private func loadDetails() async {
        state = .loading
        
        do {
            let details = try await moviesRepository.fetchMovieDetails(id: movieID)
            state = .loaded(details)
        } catch {
            state = .error(message: "Failed to load movie details.")
        }
    }
    
    private func bindWatchList() {
        watchListRepository.watchListPublisher
            .receive(on: DispatchQueue.main)
            .sink { [weak self] movies in
                guard let self else {
                    return
                }
                
                self.isInWatchList = movies.contains { $0.id == self.movieID }
            }
            .store(in: &cancellables)
    }
}

//
//  WatchListViewModel.swift
//  Movies
//
//  Created by Yuriy Gudimov on 05.06.26.
//

import Foundation
import Combine

@MainActor
final class WatchListViewModel: ObservableObject {
    @Published private(set) var state: WatchListViewState
    
    private let watchListRepository: WatchListRepositoryProtocol
    private var onMovieSelected: (Int) -> Void
    private var cancellables: Set<AnyCancellable>
    
    init(watchListRepository: WatchListRepositoryProtocol, onMovieSelected: @escaping (Int) -> Void) {
        self.watchListRepository = watchListRepository
        self.onMovieSelected = onMovieSelected
        self.cancellables = []
        
        let initialMovies = watchListRepository.fetchWatchList()
        self.state = initialMovies.isEmpty ? .empty : .loaded(initialMovies)
        
        bindWatchList()
    }
    
    func didSelectMovie(id: Int) {
        onMovieSelected(id)
    }
    
    private func bindWatchList() {
        watchListRepository.watchListPublisher
            .receive(on: DispatchQueue.main)
            .sink { [weak self] movies in
                guard let self else {
                    return
                }
                
                self.state = movies.isEmpty ? .empty : .loaded(movies)
            }
            .store(in: &cancellables)
    }
}

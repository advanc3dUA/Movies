//
//  WatchListView.swift
//  Movies
//
//  Created by Yuriy Gudimov on 05.06.26.
//

import SwiftUI
import Combine

struct WatchListView: View {
    @StateObject private var viewModel: WatchListViewModel

    init(viewModel: WatchListViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }

    var body: some View {
        content
    }

    @ViewBuilder
    private var content: some View {
        switch viewModel.state {
        case .empty:
            WatchListEmptyView()

        case let .loaded(movies):
            List(movies) { movie in
                Button {
                    viewModel.didSelectMovie(id: movie.id)
                } label: {
                    WatchListRowView(movie: movie)
                }
                .buttonStyle(.plain)
            }
            .listStyle(.plain)
        }
    }
}

#if DEBUG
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

#Preview {
    WatchListView(
        viewModel: WatchListViewModel(
            watchListRepository: WatchListPreviewRepository(),
            onMovieSelected: { _ in }
        )
    )
}
#endif

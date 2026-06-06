//
//  WatchListView.swift
//  Movies
//
//  Created by Yuriy Gudimov on 05.06.26.
//

import SwiftUI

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

#Preview {
    WatchListView(viewModel: WatchListPreviewFactory.makeViewModel())
}

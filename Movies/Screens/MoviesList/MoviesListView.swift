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
            
        case let .loaded(items):
            List(items) { item in
                MoviesListRowView(
                    item: item,
                    onToggleWatchList: {
                        viewModel.toggleWatchList(for: item.movie)
                    }
                )
                .contentShape(Rectangle())
                .onTapGesture {
                    viewModel.didSelectMovie(id: item.movie.id)
                }
            }
            .listStyle(.plain)
            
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

#Preview {
    MoviesListView(viewModel: MoviesListPreviewFactory.makeViewModel())
}

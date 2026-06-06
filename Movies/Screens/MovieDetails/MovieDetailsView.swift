//
//  MovieDetailsView.swift
//  Movies
//
//  Created by Yuriy Gudimov on 05.06.26.
//

import SwiftUI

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
                    set: { isPresented in
                        if !isPresented {
                            viewModel.dismissWatchListError()
                        }
                    }
                )) {
                    Button("OK", role: .cancel) {}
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
                    watchListButton
                    
                    VStack(alignment: .leading, spacing: 8) {
                        detailsHeader(movieDetails)
                        detailsMeta(movieDetails)
                        
                        if !movieDetails.genres.isEmpty {
                            genresText(movieDetails)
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
    
    private var watchListButton: some View {
        Button {
            viewModel.toggleWatchList()
        } label: {
            Text(viewModel.isInWatchList ? "Remove from WatchList" : "Add to WatchList")
                .frame(maxWidth: .infinity)
        }
        .buttonStyle(.borderedProminent)
    }
    
    private func detailsHeader(_ movieDetails: MovieDetails) -> some View {
        Text(movieDetails.title)
            .font(.title)
            .fontWeight(.bold)
    }
    
    private func detailsMeta(_ movieDetails: MovieDetails) -> some View {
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
    }
    
    private func genresText(_ movieDetails: MovieDetails) -> some View {
        Text(movieDetails.genres.map(\.name).joined(separator: ", "))
            .font(.subheadline)
            .foregroundStyle(.secondary)
    }
}

#Preview {
    MovieDetailsView(viewModel: MovieDetailsPreviewFactory.makeViewModel())
}

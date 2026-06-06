//
//  MoviesListRowView.swift
//  Movies
//
//  Created by Yuriy Gudimov on 05.06.26.
//

import SwiftUI

struct MoviesListRowView: View {
    let item: MoviesListItem
    let onToggleWatchList: () -> Void

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            MovieRowContentView(movie: item.movie)

            Spacer(minLength: 0)

            WatchListToggleButton(
                isSelected: item.isInWatchList,
                action: onToggleWatchList
            )
            .padding(.top, 10)
        }
    }
}

#Preview {
    MoviesListRowView(
        item: MoviesListItem(
            movie: Movie(
                id: 1,
                title: "Inception",
                overview: "A thief who steals corporate secrets through dream-sharing technology.",
                posterPath: nil,
                releaseDate: "2010-07-16",
                voteAverage: 8.4
            ),
            isInWatchList: true
        ), onToggleWatchList: {}
    )
}

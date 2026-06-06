//
//  WatchListRowView.swift
//  Movies
//
//  Created by Yuriy Gudimov on 05.06.26.
//

import SwiftUI

struct WatchListRowView: View {
    let movie: Movie

    var body: some View {
        MovieRowContentView(movie: movie)
    }
}

#Preview {
    WatchListRowView(
        movie: Movie(
            id: 1,
            title: "Inception",
            overview: "A thief who steals corporate secrets through dream-sharing technology.",
            posterPath: nil,
            releaseDate: "2010-07-16",
            voteAverage: 8.4
        )
    )
}

//
//  MovieRowContentView.swift
//  Movies
//
//  Created by Yuriy Gudimov on 06.06.26.
//

import SwiftUI

struct MovieRowContentView: View {
    let movie: Movie
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(movie.title)
                .font(.headline)
                .foregroundStyle(.primary)
            
            MovieMetaInfoView(
                releaseDate: movie.releaseDate,
                voteAverage: movie.voteAverage
            )
            
            Text(movie.overview)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .lineLimit(3)
        }
        .padding(.vertical, 8)
    }
}

#Preview {
    MovieRowContentView(
        movie:
            Movie(
                id: 2,
                title: "Interstellar",
                overview: "A team of explorers travel through a wormhole in space.",
                posterPath: nil,
                releaseDate: "2014-11-07",
                voteAverage: 8.5
            )
    )
}

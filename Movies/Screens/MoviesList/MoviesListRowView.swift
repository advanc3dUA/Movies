//
//  MoviesListRowView.swift
//  Movies
//
//  Created by Yuriy Gudimov on 05.06.26.
//

import SwiftUI

struct MoviesListRowView: View {
    let movie: Movie
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(movie.title)
                .font(.headline)
                .foregroundStyle(.primary)
            
            HStack(spacing: 12) {
                if let releaseDate = movie.releaseDate, !releaseDate.isEmpty {
                    Text(releaseDate)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                
                Text(String(format: "%.1f", movie.voteAverage))
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            
            Text(movie.overview)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .lineLimit(3)
        }
        .padding(.vertical, 8)
    }
}

#Preview {
    MoviesListRowView(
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

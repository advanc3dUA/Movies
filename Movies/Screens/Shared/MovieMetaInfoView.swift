//
//  MovieMetaInfoView.swift
//  Movies
//
//  Created by Yuriy Gudimov on 06.06.26.
//

import SwiftUI

struct MovieMetaInfoView: View {
    let releaseDate: String?
    let voteAverage: Double

    var body: some View {
        HStack(spacing: 12) {
            if let releaseDate, !releaseDate.isEmpty {
                Text(releaseDate)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            Text(String(format: "%.1f", voteAverage))
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
    }
}

#Preview {
    MovieMetaInfoView(releaseDate: "2014-02-20", voteAverage: 8.8)
}

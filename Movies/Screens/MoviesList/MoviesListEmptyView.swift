//
//  MoviesListEmptyView.swift
//  Movies
//
//  Created by Yuriy Gudimov on 05.06.26.
//

import SwiftUI

struct MoviesListEmptyView: View {
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "film")
                .font(.system(size: 40))
                .foregroundStyle(.secondary)

            Text("No Movies")
                .font(.title3)
                .fontWeight(.semibold)

            Text("The movie list is empty.")
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding()
    }
}

#Preview {
    MoviesListEmptyView()
}

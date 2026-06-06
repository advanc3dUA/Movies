//
//  MoviesListEmptyView.swift
//  Movies
//
//  Created by Yuriy Gudimov on 05.06.26.
//

import SwiftUI

struct MoviesListEmptyView: View {
    var body: some View {
        StatePlaceholderView(
            systemImage: "film",
            title: "No Movies",
            message: "The movie list is empty."
        )
    }
}

#Preview {
    MoviesListEmptyView()
}

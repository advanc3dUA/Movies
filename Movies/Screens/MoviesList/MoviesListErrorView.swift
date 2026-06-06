//
//  MoviesListErrorView.swift
//  Movies
//
//  Created by Yuriy Gudimov on 05.06.26.
//

import SwiftUI

import SwiftUI

struct MoviesListErrorView: View {
    let message: String
    let onRetry: () -> Void

    var body: some View {
        StatePlaceholderView(
            systemImage: "exclamationmark.triangle",
            title: "Failed to Load Movies",
            message: message,
            actionTitle: "Retry",
            onAction: onRetry
        )
    }
}

#Preview {
    MoviesListErrorView(message: "Failed to load movies.", onRetry: {})
}

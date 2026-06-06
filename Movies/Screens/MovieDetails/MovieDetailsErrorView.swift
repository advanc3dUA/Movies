//
//  MovieDetailsErrorView.swift
//  Movies
//
//  Created by Yuriy Gudimov on 05.06.26.
//

import SwiftUI

struct MovieDetailsErrorView: View {
    let message: String
    let onRetry: () -> Void

    var body: some View {
        StatePlaceholderView(
            systemImage: "exclamationmark.triangle",
            title: "Failed to Load Details",
            message: message,
            actionTitle: "Retry",
            onAction: onRetry
        )
    }
}

#Preview {
    MoviesListErrorView(message: "Failed to load Details.", onRetry: {})
}

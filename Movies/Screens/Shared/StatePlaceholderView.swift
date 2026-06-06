//
//  StatePlaceholderView.swift
//  Movies
//
//  Created by Yuriy Gudimov on 06.06.26.
//

import SwiftUI

struct StatePlaceholderView: View {
    let systemImage: String
    let title: String
    let message: String
    let actionTitle: String?
    let onAction: (() -> Void)?

    init(
        systemImage: String,
        title: String,
        message: String,
        actionTitle: String? = nil,
        onAction: (() -> Void)? = nil
    ) {
        self.systemImage = systemImage
        self.title = title
        self.message = message
        self.actionTitle = actionTitle
        self.onAction = onAction
    }

    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: systemImage)
                .font(.system(size: 40))
                .foregroundStyle(.secondary)

            Text(title)
                .font(.title3)
                .fontWeight(.semibold)

            Text(message)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)

            if let actionTitle, let onAction {
                Button(actionTitle, action: onAction)
                    .buttonStyle(.borderedProminent)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding()
    }
}

#Preview {
    StatePlaceholderView(
        systemImage: "film",
        title: "No Movies",
        message: "The movie list is empty."
    )
}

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
        VStack(spacing: 16) {
            Image(systemName: "exclamationmark.triangle")
                .font(.system(size: 40))
                .foregroundStyle(.secondary)

            Text("Failed to Load Details")
                .font(.title3)
                .fontWeight(.semibold)

            Text(message)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)

            Button("Retry", action: onRetry)
                .buttonStyle(.borderedProminent)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding()
    }
}

#Preview {
    MovieDetailsErrorView(message: "Oops, something went wrong", onRetry: { })
}

//
//  WatchListToggleButton.swift
//  Movies
//
//  Created by Yuriy Gudimov on 06.06.26.
//

import SwiftUI

struct WatchListToggleButton: View {
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            WatchListBookmarkView(isSelected: isSelected)
                .font(.title3)
                .frame(width: 28, height: 28)
        }
        .buttonStyle(.plain)
        .contentShape(Rectangle())
        .accessibilityLabel(isSelected ? "Remove from WatchList" : "Add to WatchList")
    }
}

#Preview {
    VStack(spacing: 16) {
        WatchListToggleButton(isSelected: false, action: {})
        WatchListToggleButton(isSelected: true, action: {})
    }
    .padding()
}

//
//  WatchListBookmarkView.swift
//  Movies
//
//  Created by Yuriy Gudimov on 06.06.26.
//

import SwiftUI

struct WatchListBookmarkView: View {
    let isSelected: Bool

    var body: some View {
        Image(systemName: isSelected ? "bookmark.fill" : "bookmark")
            .foregroundStyle(isSelected ? .red : .secondary)
            .font(.system(size: 40))
    }
}

#Preview {
    VStack(spacing: 16) {
        WatchListBookmarkView(isSelected: false)
        WatchListBookmarkView(isSelected: true)
    }
    .padding()
}

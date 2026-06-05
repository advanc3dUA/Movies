//
//  WatchListEmptyView.swift
//  Movies
//
//  Created by Yuriy Gudimov on 05.06.26.
//

import SwiftUI

struct WatchListEmptyView: View {
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "bookmark")
                .font(.system(size: 40))
                .foregroundStyle(.secondary)

            Text("WatchList is Empty")
                .font(.title3)
                .fontWeight(.semibold)

            Text("Add movies from the details screen to see them here.")
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding()
    }
}

#Preview {
    WatchListEmptyView()
}

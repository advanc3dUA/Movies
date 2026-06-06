//
//  WatchListEmptyView.swift
//  Movies
//
//  Created by Yuriy Gudimov on 05.06.26.
//

import SwiftUI

struct WatchListEmptyView: View {
    var body: some View {
        StatePlaceholderView(
            systemImage: "bookmark",
            title: "WatchList is Empty",
            message: "Add movies from the details screen to see them here."
        )
    }
}

#Preview {
    WatchListEmptyView()
}

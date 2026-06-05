//
//  TMDBEndpoint.swift
//  Movies
//
//  Created by Yuriy Gudimov on 05.06.26.
//

import Foundation

enum TMDBEndpoint {
    static func movies() -> HTTPRequest {
        HTTPRequest(
            path: "/movie/popular",
            queryItems: [
                URLQueryItem(name: "language", value: "en-US"),
                URLQueryItem(name: "page", value: "1")
            ]
        )
    }
    
    static func movieDetails(id: Int) -> HTTPRequest {
        HTTPRequest(
            path: "/movie/\(id)",
            queryItems: [
                URLQueryItem(name: "language", value: "en-US")
            ]
        )
    }
}

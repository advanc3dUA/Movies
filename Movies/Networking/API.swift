//
//  API.swift
//  Movies
//
//  Created by Yuriy Gudimov on 05.06.26.
//

import Foundation

enum API {
    static let scheme = "https"
    static let host = "api.themoviedb.org"
    static let basePath = "/3"
    static let imageBaseURLString = "https://image.tmdb.org/t/p/w500"
    
    static var authorizationHeaderValue: String {
        "Bearer \(APISecrets.readAccessToken)"
    }
}

//
//  NetworkError.swift
//  Movies
//
//  Created by Yuriy Gudimov on 05.06.26.
//

import Foundation

enum NetworkError: Error, Equatable {
    case invalidURL
    case invalidResponse
    case requestFailed(statusCode: Int)
    case decodingFailed
    case transportError
}

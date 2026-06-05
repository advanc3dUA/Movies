//
//  HTTPRequest.swift
//  Movies
//
//  Created by Yuriy Gudimov on 05.06.26.
//

import Foundation

struct HTTPRequest {
    let path: String
    let method: String
    let queryItems: [URLQueryItem]
    let headers: [String: String]
    
    init(path: String, method: String = "GET", queryItems: [URLQueryItem] = [], headers: [String : String] = [:]) {
        self.path = path
        self.method = method
        self.queryItems = queryItems
        self.headers = headers
    }
}

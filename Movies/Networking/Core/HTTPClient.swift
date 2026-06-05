//
//  HTTPClient.swift
//  Movies
//
//  Created by Yuriy Gudimov on 05.06.26.
//

import Foundation

final class HTTPClient {
    private let session: URLSession
    private let decoder: JSONDecoder
    
    init(session: URLSession = .shared, decoder: JSONDecoder = JSONDecoder()) {
        self.session = session
        self.decoder = decoder
    }
    
    func perform<T: Decodable>(_ request: HTTPRequest) async throws -> T {
        var components = URLComponents()
        components.scheme = API.scheme
        components.host = API.host
        components.path = API.basePath + request.path
        components.queryItems = request.queryItems.isEmpty ? nil : request.queryItems
        
        guard let url = components.url else {
            throw NetworkError.invalidURL
        }
        
        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = request.method
        
        var allHeaders = request.headers
        allHeaders["Authorization"] = API.authorizationHeaderValue
        allHeaders["Accept"] = "application/json"
        
        for (header, value) in allHeaders {
            urlRequest.setValue(value, forHTTPHeaderField: header)
        }
        
        let data: Data
        let response: URLResponse
        
        do {
            (data, response) = try await session.data(for: urlRequest)
        } catch {
            throw NetworkError.transportError
        }
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw NetworkError.invalidResponse
        }
        
        guard (200..<300).contains(httpResponse.statusCode) else {
            throw NetworkError.requestFailed(statusCode: httpResponse.statusCode)
        }
        
        do {
            return try decoder.decode(T.self, from: data)
        } catch {
            throw NetworkError.decodingFailed
        }
    }
}

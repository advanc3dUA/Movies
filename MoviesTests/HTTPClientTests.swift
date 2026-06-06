//
//  HTTPClientTests.swift
//  MoviesTests
//
//  Created by Yuriy Gudimov on 06.06.26.
//

import XCTest
@testable import Movies

@MainActor
final class HTTPClientTests: XCTestCase {
    private var sut: HTTPClient!
    private var session: URLSession!

    override func setUp() {
        super.setUp()

        let configuration = URLSessionConfiguration.ephemeral
        configuration.protocolClasses = [MockURLProtocol.self]
        session = URLSession(configuration: configuration)

        sut = HTTPClient(session: session)
        MockURLProtocol.requestHandler = nil
        MockURLProtocol.error = nil
    }

    override func tearDown() {
        MockURLProtocol.requestHandler = nil
        MockURLProtocol.error = nil
        session = nil
        sut = nil
        super.tearDown()
    }

    func test_perform_buildsRequestWithExpectedURLAndHeaders() async throws {
        // Arrange
        let request = HTTPRequest(
            path: "/movie/popular",
            queryItems: [
                URLQueryItem(name: "language", value: "en-US"),
                URLQueryItem(name: "page", value: "1")
            ]
        )

        MockURLProtocol.requestHandler = { request in
            XCTAssertEqual(request.url?.absoluteString, "https://api.themoviedb.org/3/movie/popular?language=en-US&page=1")
            XCTAssertEqual(request.httpMethod, "GET")
            XCTAssertEqual(request.value(forHTTPHeaderField: "Accept"), "application/json")
            XCTAssertEqual(request.value(forHTTPHeaderField: "Authorization"), API.authorizationHeaderValue)

            let response = HTTPURLResponse(url: try XCTUnwrap(request.url), statusCode: 200, httpVersion: nil, headerFields: nil)!

            let data = #"{"results":[]}"#.data(using: .utf8)!
            return (response, data)
        }

        // Act
        let response: MoviesResponseDTO = try await sut.perform(request)

        // Assert
        XCTAssertTrue(response.results.isEmpty)
    }

    func test_perform_throwsTransportError_whenSessionThrowsError() async {
        // Arrange
        let request = HTTPRequest(path: "/movie/popular")
        MockURLProtocol.error = URLError(.notConnectedToInternet)

        // Act
        do {
            let _: MoviesResponseDTO = try await sut.perform(request)
            XCTFail("Expected transportError")
        } catch let error as NetworkError {
            // Assert
            XCTAssertEqual(error, .transportError)
        } catch {
            XCTFail("Expected NetworkError, got \(error)")
        }
    }

    func test_perform_throwsRequestFailed_whenStatusCodeIsNot2xx() async {
        // Arrange
        let request = HTTPRequest(path: "/movie/popular")

        MockURLProtocol.requestHandler = { request in
            let response = HTTPURLResponse(url: try XCTUnwrap(request.url), statusCode: 401, httpVersion: nil, headerFields: nil)!

            let data = Data()
            return (response, data)
        }

        // Act
        do {
            let _: MoviesResponseDTO = try await sut.perform(request)
            XCTFail("Expected requestFailed")
        } catch let error as NetworkError {
            // Assert
            XCTAssertEqual(error, .requestFailed(statusCode: 401))
        } catch {
            XCTFail("Expected NetworkError, got \(error)")
        }
    }

    func test_perform_throwsDecodingFailed_whenResponseDataDoesNotMatchType() async {
        // Arrange
        let request = HTTPRequest(path: "/movie/popular")

        MockURLProtocol.requestHandler = { request in
            let response = HTTPURLResponse(url: try XCTUnwrap(request.url), statusCode: 200, httpVersion: nil, headerFields: nil)!

            let data = #"{"invalid":"payload"}"#.data(using: .utf8)!
            return (response, data)
        }

        // Act
        do {
            let _: MoviesResponseDTO = try await sut.perform(request)
            XCTFail("Expected decodingFailed")
        } catch let error as NetworkError {
            // Assert
            XCTAssertEqual(error, .decodingFailed)
        } catch {
            XCTFail("Expected NetworkError, got \(error)")
        }
    }
}

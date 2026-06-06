//
//  TMDBMoviesRepositoryTests.swift
//  MoviesTests
//
//  Created by Yuriy Gudimov on 06.06.26.
//

import XCTest
@testable import Movies

@MainActor
final class TMDBMoviesRepositoryTests: XCTestCase {
    private var sut: TMDBMoviesRepository!
    private var session: URLSession!
    private var httpClient: HTTPClient!

    override func setUp() {
        super.setUp()

        let configuration = URLSessionConfiguration.ephemeral
        configuration.protocolClasses = [MockURLProtocol.self]
        session = URLSession(configuration: configuration)
        httpClient = HTTPClient(session: session)
        sut = TMDBMoviesRepository(httpClient: httpClient)

        MockURLProtocol.requestHandler = nil
        MockURLProtocol.error = nil
    }

    override func tearDown() {
        MockURLProtocol.requestHandler = nil
        MockURLProtocol.error = nil
        sut = nil
        httpClient = nil
        session = nil
        super.tearDown()
    }

    func test_fetchMovies_returnsMappedMovies() async throws {
        // Arrange
        MockURLProtocol.requestHandler = { request in
            let response = HTTPURLResponse(url: try XCTUnwrap(request.url), statusCode: 200, httpVersion: nil, headerFields: nil)!

            let data = """
            {
              "results": [
                {
                  "id": 1,
                  "title": "Inception",
                  "overview": "Overview",
                  "poster_path": "/poster.jpg",
                  "release_date": "2010-07-16",
                  "vote_average": 8.4
                }
              ]
            }
            """.data(using: .utf8)!

            return (response, data)
        }

        // Act
        let movies = try await sut.fetchMovies()

        // Assert
        XCTAssertEqual(movies.count, 1)
        XCTAssertEqual(movies.first?.id, 1)
        XCTAssertEqual(movies.first?.title, "Inception")
        XCTAssertEqual(movies.first?.posterPath, "/poster.jpg")
        XCTAssertEqual(movies.first?.releaseDate, "2010-07-16")
        XCTAssertEqual(movies.first?.voteAverage, 8.4)
    }

    func test_fetchMovieDetails_returnsMappedMovieDetails() async throws {
        // Arrange
        MockURLProtocol.requestHandler = { request in
            let response = HTTPURLResponse(url: try XCTUnwrap(request.url), statusCode: 200, httpVersion: nil, headerFields: nil)!

            let data = """
            {
              "id": 1,
              "title": "Inception",
              "overview": "Overview",
              "poster_path": "/poster.jpg",
              "backdrop_path": "/backdrop.jpg",
              "release_date": "2010-07-16",
              "vote_average": 8.4,
              "runtime": 148,
              "genres": [
                { "id": 10, "name": "Sci-Fi" },
                { "id": 20, "name": "Action" }
              ]
            }
            """.data(using: .utf8)!

            return (response, data)
        }

        // Act
        let details = try await sut.fetchMovieDetails(id: 1)

        // Assert
        XCTAssertEqual(details.id, 1)
        XCTAssertEqual(details.title, "Inception")
        XCTAssertEqual(details.backdropPath, "/backdrop.jpg")
        XCTAssertEqual(details.runtime, 148)
        XCTAssertEqual(details.genres.count, 2)
        XCTAssertEqual(details.genres.first?.name, "Sci-Fi")
    }
}

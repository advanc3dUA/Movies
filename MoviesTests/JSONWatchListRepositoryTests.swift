//
//  JSONWatchListRepositoryTests.swift
//  MoviesTests
//
//  Created by Yuriy Gudimov on 06.06.26.
//

import XCTest
@testable import Movies

@MainActor
final class JSONWatchListRepositoryTests: XCTestCase {
    private var sut: JSONWatchListRepository!
    private var fileURL: URL!

    override func setUp() {
        super.setUp()

        fileURL = FileManager.default.temporaryDirectory
            .appendingPathComponent(UUID().uuidString, isDirectory: true)
            .appendingPathComponent("watchlist.json")

        sut = JSONWatchListRepository(fileURL: fileURL)
    }

    override func tearDown() {
        if let directoryURL = fileURL?.deletingLastPathComponent() {
            try? FileManager.default.removeItem(at: directoryURL)
        }

        sut = nil
        fileURL = nil
        super.tearDown()
    }

    func test_add_insertsMovieAtBeginning() throws {
        // Arrange
        let firstMovie = makeMovie(id: 1, title: "First")
        let secondMovie = makeMovie(id: 2, title: "Second")

        // Act
        try sut.add(firstMovie)
        try sut.add(secondMovie)

        // Assert
        XCTAssertEqual(sut.fetchWatchList().map(\.id), [2, 1])
    }

    func test_add_doesNotDuplicateMovie_whenMovieAlreadyExists() throws {
        // Arrange
        let movie = makeMovie(id: 1, title: "Inception")

        // Act
        try sut.add(movie)
        try sut.add(movie)

        // Assert
        XCTAssertEqual(sut.fetchWatchList().count, 1)
    }

    func test_remove_deletesMovieWithMatchingID() throws {
        // Arrange
        let movie = makeMovie(id: 1, title: "Inception")
        try sut.add(movie)

        // Act
        try sut.remove(movieID: 1)

        // Assert
        XCTAssertTrue(sut.fetchWatchList().isEmpty)
    }

    func test_toggle_addsMovie_whenMovieIsAbsent() throws {
        // Arrange
        let movie = makeMovie(id: 1, title: "Inception")

        // Act
        try sut.toggle(movie)

        // Assert
        XCTAssertEqual(sut.fetchWatchList().map(\.id), [1])
    }

    func test_toggle_removesMovie_whenMovieExists() throws {
        // Arrange
        let movie = makeMovie(id: 1, title: "Inception")
        try sut.add(movie)

        // Act
        try sut.toggle(movie)

        // Assert
        XCTAssertTrue(sut.fetchWatchList().isEmpty)
    }

    func test_init_loadsPreviouslySavedMovies() throws {
        // Arrange
        let movie = makeMovie(id: 1, title: "Inception")
        try sut.add(movie)

        // Act
        let repository = JSONWatchListRepository(fileURL: fileURL)

        // Assert
        XCTAssertEqual(repository.fetchWatchList().map(\.id), [1])
    }

    private func makeMovie(id: Int, title: String) -> Movie {
        Movie(
            id: id,
            title: title,
            overview: "Overview",
            posterPath: nil,
            releaseDate: "2010-07-16",
            voteAverage: 8.4
        )
    }
}

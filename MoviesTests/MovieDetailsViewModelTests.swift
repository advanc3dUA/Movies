//
//  MovieDetailsViewModelTests.swift
//  MoviesTests
//
//  Created by Yuriy Gudimov on 06.06.26.
//

import XCTest
@testable import Movies

@MainActor
final class MovieDetailsViewModelTests: XCTestCase {
    private var sut: MovieDetailsViewModel!
    private var moviesRepository: MockMoviesRepository!
    private var watchListRepository: MockWatchListRepository!

    override func setUp() {
        super.setUp()

        moviesRepository = MockMoviesRepository()
        watchListRepository = MockWatchListRepository()
    }

    override func tearDown() {
        sut = nil
        moviesRepository = nil
        watchListRepository = nil
        super.tearDown()
    }

    func test_loadIfNeeded_setsLoadedState_whenRepositoryReturnsDetails() async {
        // Arrange
        moviesRepository.fetchMovieDetailsResult = .success(makeMovieDetails(id: 1))
        sut = makeSUT(movieID: 1)

        // Act
        await sut.loadIfNeeded()

        // Assert
        XCTAssertEqual(sut.state, .loaded(makeMovieDetails(id: 1)))
    }

    func test_loadIfNeeded_setsErrorState_whenRepositoryThrowsError() async {
        // Arrange
        moviesRepository.fetchMovieDetailsResult = .failure(MockError.notStubbed)
        sut = makeSUT(movieID: 1)

        // Act
        await sut.loadIfNeeded()

        // Assert
        XCTAssertEqual(sut.state, .error(message: "Failed to load movie details."))
    }

    func test_init_setsIsInWatchList_whenRepositoryAlreadyContainsMovie() {
        // Arrange
        watchListRepository = MockWatchListRepository(initialMovies: [makeMovie(id: 1, title: "Inception")])

        // Act
        sut = makeSUT(movieID: 1)

        // Assert
        XCTAssertTrue(sut.isInWatchList)
    }

    func test_watchListPublisherUpdate_updatesIsInWatchList() async {
        // Arrange
        sut = makeSUT(movieID: 1)

        // Act
        watchListRepository.send([makeMovie(id: 1, title: "Inception")])

        let expectation = expectation(description: "WatchList update delivered")
        DispatchQueue.main.async {
            expectation.fulfill()
        }
        await fulfillment(of: [expectation], timeout: 1.0)

        // Assert
        XCTAssertTrue(sut.isInWatchList)
    }

    func test_toggleWatchList_callsRepositoryToggle_whenDetailsAreLoaded() async {
        // Arrange
        moviesRepository.fetchMovieDetailsResult = .success(makeMovieDetails(id: 1))
        sut = makeSUT(movieID: 1)
        await sut.loadIfNeeded()

        // Act
        sut.toggleWatchList()

        // Assert
        XCTAssertEqual(watchListRepository.toggleCallCount, 1)
        XCTAssertEqual(watchListRepository.lastToggledMovie?.id, 1)
    }

    private func makeSUT(movieID: Int) -> MovieDetailsViewModel {
        MovieDetailsViewModel(
            movieID: movieID,
            moviesRepository: moviesRepository,
            watchListRepository: watchListRepository
        )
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

    private func makeMovieDetails(id: Int) -> MovieDetails {
        MovieDetails(
            id: id,
            title: "Inception",
            overview: "Overview",
            posterPath: nil,
            backdropPath: nil,
            releaseDate: "2010-07-16",
            voteAverage: 8.4,
            runtime: 148,
            genres: [MovieGenre(id: 1, name: "Sci-Fi")]
        )
    }
}

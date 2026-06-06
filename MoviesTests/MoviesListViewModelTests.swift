//
//  MoviesListViewModelTests.swift
//  MoviesTests
//
//  Created by Yuriy Gudimov on 06.06.26.
//

import XCTest
@testable import Movies

@MainActor
final class MoviesListViewModelTests: XCTestCase {
    private var sut: MoviesListViewModel!
    private var moviesRepository: MockMoviesRepository!
    private var watchListRepository: MockWatchListRepository!
    private var selectedMovieID: Int?

    override func setUp() {
        super.setUp()

        moviesRepository = MockMoviesRepository()
        watchListRepository = MockWatchListRepository()
        selectedMovieID = nil
    }

    override func tearDown() {
        sut = nil
        moviesRepository = nil
        watchListRepository = nil
        selectedMovieID = nil
        super.tearDown()
    }

    func test_loadIfNeeded_setsLoadedState_whenRepositoryReturnsMovies() async {
        // Arrange
        moviesRepository.fetchMoviesResult = .success([makeMovie(id: 1, title: "Inception")])
        sut = makeSUT()

        // Act
        await sut.loadIfNeeded()

        // Assert
        XCTAssertEqual(
            sut.state,
            .loaded([
                MoviesListItem(
                    movie: makeMovie(id: 1, title: "Inception"),
                    isInWatchList: false
                )
            ])
        )
    }

    func test_loadIfNeeded_setsEmptyState_whenRepositoryReturnsNoMovies() async {
        // Arrange
        moviesRepository.fetchMoviesResult = .success([])
        sut = makeSUT()

        // Act
        await sut.loadIfNeeded()

        // Assert
        XCTAssertEqual(sut.state, .empty)
    }

    func test_loadIfNeeded_setsErrorState_whenRepositoryThrowsError() async {
        // Arrange
        moviesRepository.fetchMoviesResult = .failure(MockError.notStubbed)
        sut = makeSUT()

        // Act
        await sut.loadIfNeeded()

        // Assert
        XCTAssertEqual(sut.state, .error(message: "Failed to load movies"))
    }

    func test_loadIfNeeded_doesNotFetchAgain_whenStateIsNotIdle() async {
        // Arrange
        moviesRepository.fetchMoviesResult = .success([makeMovie(id: 1, title: "Inception")])
        sut = makeSUT()

        // Act
        await sut.loadIfNeeded()
        await sut.loadIfNeeded()

        // Assert
        XCTAssertEqual(moviesRepository.fetchMoviesCallCount, 1)
    }

    func test_didSelectMovie_callsSelectionClosureWithMovieID() {
        // Arrange
        sut = makeSUT()

        // Act
        sut.didSelectMovie(id: 42)

        // Assert
        XCTAssertEqual(selectedMovieID, 42)
    }
    
    func test_loadIfNeeded_setsLoadedStateWithWatchListFlag_whenMovieIsInWatchList() async throws {
        // Arrange
        let movie = makeMovie(id: 1, title: "Inception")
        moviesRepository.fetchMoviesResult = .success([movie])
        try watchListRepository.add(movie)
        sut = makeSUT()

        // Act
        await sut.loadIfNeeded()

        // Assert
        XCTAssertEqual(
            sut.state,
            .loaded([
                MoviesListItem(movie: movie, isInWatchList: true)
            ])
        )
    }

    private func makeSUT() -> MoviesListViewModel {
        MoviesListViewModel(
            moviesRepository: moviesRepository,
            watchListRepository: watchListRepository,
            onMovieSelected: { [weak self] movieID in
                self?.selectedMovieID = movieID
            }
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
}

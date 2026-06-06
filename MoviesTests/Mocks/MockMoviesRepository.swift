//
//  MockMoviesRepository.swift
//  MoviesTests
//
//  Created by Yuriy Gudimov on 06.06.26.
//

import Foundation
@testable import Movies

final class MockMoviesRepository: MoviesRepositoryProtocol {
    var fetchMoviesResult: Result<[Movie], Error> = .success([])
    var fetchMovieDetailsResult: Result<MovieDetails, Error> = .failure(MockError.notStubbed)
    
    private(set) var fetchMoviesCallCount: Int = 0
    private(set) var fetchMovieDetailsCallCount: Int = 0
    private(set) var lastRequestedMovieID: Int?
    
    func fetchMovies() async throws -> [Movie] {
        fetchMoviesCallCount += 1
        return try fetchMoviesResult.get()
    }
    
    func fetchMovieDetails(id: Int) async throws -> MovieDetails {
        fetchMovieDetailsCallCount += 1
        lastRequestedMovieID = id
        return try fetchMovieDetailsResult.get()
    }
}

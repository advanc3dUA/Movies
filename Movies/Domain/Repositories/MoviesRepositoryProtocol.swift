//
//  MoviesRepositoryProtocol.swift
//  Movies
//
//  Created by Yuriy Gudimov on 05.06.26.
//

import Foundation

protocol MoviesRepositoryProtocol {
    func fetchMovies() async throws -> [Movie]
    func fetchMovieDetails(id: Int) async throws -> MovieDetails
}

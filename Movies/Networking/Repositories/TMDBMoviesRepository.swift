//
//  TMDBMoviesRepository.swift
//  Movies
//
//  Created by Yuriy Gudimov on 05.06.26.
//

import Foundation

final class TMDBMoviesRepository: MoviesRepositoryProtocol {
    private let httpClient: HTTPClient
    
    init(httpClient: HTTPClient = HTTPClient()) {
        self.httpClient = httpClient
    }
    
    func fetchMovies() async throws -> [Movie] {
        let response: MoviesResponseDTO = try await httpClient.perform(TMDBEndpoint.movies())
        return response.results.map(MovieMapper.map)
    }
    
    func fetchMovieDetails(id: Int) async throws -> MovieDetails {
        let dto: MovieDetailsDTO = try await httpClient.perform(TMDBEndpoint.movieDetails(id: id))
        return MovieMapper.map(dto)
    }
    
    
}

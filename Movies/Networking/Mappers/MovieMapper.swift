//
//  MovieMapper.swift
//  Movies
//
//  Created by Yuriy Gudimov on 05.06.26.
//

import Foundation

enum MovieMapper {
    static func map(_ dto: MovieDTO) -> Movie {
        Movie(
            id: dto.id,
            title: dto.title,
            overview: dto.overview,
            posterPath: dto.posterPath,
            releaseDate: dto.releaseDate,
            voteAverage: dto.voteAverage
        )
    }
    
    static func map(_ dto: MovieDetailsDTO) -> MovieDetails {
        MovieDetails(
            id: dto.id,
            title: dto.title,
            overview: dto.overview,
            posterPath: dto.posterPath,
            backdropPath: dto.backdropPath,
            releaseDate: dto.releaseDate,
            voteAverage: dto.voteAverage,
            runtime: dto.runtime,
            genres: dto.genres.map({ genreDTO in
                MovieGenre(id: genreDTO.id, name: genreDTO.name)
            })
        )
    }
}

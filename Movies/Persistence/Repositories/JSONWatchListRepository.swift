//
//  JSONWatchListRepository.swift
//  Movies
//
//  Created by Yuriy Gudimov on 05.06.26.
//

import Foundation
import Combine

final class JSONWatchListRepository: WatchListRepositoryProtocol {
    private let fileManager: FileManager
    private let encoder: JSONEncoder
    private let decoder: JSONDecoder
    private let fileURL: URL
    private let subject: CurrentValueSubject<[Movie], Never>
    
    var watchListPublisher: AnyPublisher<[Movie], Never> {
        subject.eraseToAnyPublisher()
    }
    
    init(fileManager: FileManager = .default, encoder: JSONEncoder = JSONEncoder(), decoder: JSONDecoder = JSONDecoder()) {
        self.fileManager = fileManager
        self.encoder = encoder
        self.decoder = decoder
        self.fileURL = Self.makeFileURL(fileManager: fileManager)
        self.subject = CurrentValueSubject(
            Self.loadInitialWatchList(
                from: fileURL,
                fileManager: fileManager,
                decoder: decoder
            )
        )
    }
    
    init(fileURL: URL, fileManager: FileManager = .default, encoder: JSONEncoder = JSONEncoder(), decoder: JSONDecoder = JSONDecoder()) {
        self.fileManager = fileManager
        self.encoder = encoder
        self.decoder = decoder
        self.fileURL = fileURL
        self.subject = CurrentValueSubject(
            Self.loadInitialWatchList(
                from: fileURL,
                fileManager: fileManager,
                decoder: decoder
            )
        )
    }
    
    func fetchWatchList() -> [Movie] {
        subject.value
    }
    
    func contains(movieID: Int) -> Bool {
        subject.value.contains { $0.id == movieID }
    }
    
    func add(_ movie: Movie) throws {
        guard !contains(movieID: movie.id) else {
            return
        }
        
        var updatedWatchList = subject.value
        updatedWatchList.insert(movie, at: 0)
        
        try persist(updatedWatchList)
    }
    
    func remove(movieID: Int) throws {
        var updatedWatchList = subject.value
        updatedWatchList.removeAll(where: { $0.id == movieID })
        
        try persist(updatedWatchList)
    }
    
    func toggle(_ movie: Movie) throws {
        if contains(movieID: movie.id) {
            try remove(movieID: movie.id)
        } else {
            try add(movie)
        }
    }
    
    //MARK: - Helpers
    private static func makeFileURL(fileManager: FileManager) -> URL {
        let baseURL =
        fileManager.urls(for: .applicationSupportDirectory, in: .userDomainMask).first
        ?? fileManager.urls(for: .documentDirectory, in: .userDomainMask).first
        ?? fileManager.temporaryDirectory
        
        let directoryURL = baseURL.appendingPathComponent("Movies", isDirectory: true)
        return directoryURL.appendingPathComponent("watchlist.json")
    }
    
    private static func loadInitialWatchList(from fileURL: URL, fileManager: FileManager, decoder: JSONDecoder) -> [Movie] {
        guard fileManager.fileExists(atPath: fileURL.path()) else {
            return []
        }
        
        do {
            let data = try Data(contentsOf: fileURL)
            return try decoder.decode([Movie].self, from: data)
        } catch {
            return []
        }
    }
    
    private func persist(_ movies: [Movie]) throws {
        let directoryURL = fileURL.deletingLastPathComponent()
        
        if !fileManager.fileExists(atPath: directoryURL.path()) {
            do {
                try fileManager.createDirectory(at: directoryURL, withIntermediateDirectories: true)
            } catch {
                throw WatchListStorageError.failedToCreateDirectory
            }
        }
        
        let data: Data
        do {
            data = try encoder.encode(movies)
        } catch {
            throw WatchListStorageError.failedToEncode
        }
        
        do {
            try data.write(to: fileURL, options: .atomic)
        } catch {
            throw WatchListStorageError.failedToWrite
        }
        
        subject.send(movies)
    }
}

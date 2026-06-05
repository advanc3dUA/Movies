//
//  WatchListStorageError.swift
//  Movies
//
//  Created by Yuriy Gudimov on 05.06.26.
//

import Foundation

enum WatchListStorageError: Error, Equatable {
    case failedToCreateDirectory
    case failedToEncode
    case failedToWrite
}

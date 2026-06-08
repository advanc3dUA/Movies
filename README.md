# Movies

A small iOS movie app built to demonstrate multi-screen coordination with UIKit, SwiftUI, and MVVM-C.

## Features

- Browse a list of popular movies from TMDB
- Open a dedicated movie details screen
- Add and remove movies from a WatchList
- Keep WatchList state in sync across `Movies`, `Details`, and `WatchList`
- Persist the WatchList locally in JSON between app launches

## Tech Stack

- iOS v16+
- Swift
- UIKit navigation + SwiftUI screens
- MVVM-C
- `URLSession` with `async/await`
- Combine
- XCTest

## Architecture

The project is split into a few clear layers:

- `App`
  Composition root, app lifecycle, and `AppCoordinator`
- `Domain`
  Core models and repository contracts
- `Networking`
  HTTP client, endpoints, DTOs, mappers, and TMDB repository
- `Persistence`
  JSON-backed WatchList storage
- `Screens`
  Feature UI, view models, and shared SwiftUI components

`AppCoordinator` owns navigation, while view models own screen state and interact with repositories through protocols. This keeps UIKit navigation concerns out of SwiftUI views and keeps data sources replaceable.

## Project Structure

```text
Movies/
  App/
  Domain/
  Networking/
  Persistence/
  Screens/
  Resources/
MoviesTests/
```

## Running the App

1. Open `Movies.xcodeproj` in Xcode.
2. Create `Movies/Networking/APISecrets.swift` from `APISecrets.swift.example` and add a valid TMDB read access token.
3. Run the `Movies` scheme.

## Notes

- The app currently focuses on architecture and screen coordination rather than rich visuals.
- Movie posters are available in the API payload, but the UI currently uses text-first layouts.
- The WatchList uses local JSON persistence, not Core Data or SwiftData.

## Possible Improvements

- Poster and backdrop image loading
- Search and pagination
- Better error presentation and recovery
- Formatting dates and ratings for UI
- UI polish

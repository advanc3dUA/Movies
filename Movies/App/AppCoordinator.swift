//
//  AppCoordinator.swift
//  Movies
//
//  Created by Yuriy Gudimov on 05.06.26.
//

import UIKit
import SwiftUI

@MainActor
final class AppCoordinator {
    private let appDependencies: AppDependencies
    private let tabBarController = UITabBarController()
    
    init(appDependencies: AppDependencies) {
        self.appDependencies = appDependencies
    }
    
    func start() -> UIViewController {
        let moviesViewController = makeMoviesRootViewController()
        let watchListViewController = makeWatchListRootViewController()
        
        tabBarController.viewControllers = [moviesViewController, watchListViewController]
        
        return tabBarController
    }
    
    private func makeMoviesRootViewController() -> UIViewController {
        let navigationController = UINavigationController()
        
        let viewModel = MoviesListViewModel(moviesRepository: appDependencies.moviesRepository, watchListRepository: appDependencies.watchListRepository) { [weak self, weak navigationController] movieID in
            guard let navigationController else {
                return
            }
            
            self?.showMovieDetails(movieID: movieID, in: navigationController)
        }
        
        let rootView = MoviesListView(viewModel: viewModel)
        let hostingController = UIHostingController(rootView: rootView)
        hostingController.title = "Movies"
        
        navigationController.viewControllers = [hostingController]
        navigationController.tabBarItem = UITabBarItem(title: "Movies", image: UIImage(systemName: "film"), tag: 0)
        
        return navigationController
    }
    
    private func makeWatchListRootViewController() -> UIViewController {
        let navigationController = UINavigationController()
        
        let viewModel = WatchListViewModel(watchListRepository: appDependencies.watchListRepository) {[weak self, weak navigationController] movieID in
            guard let navigationController else {
                return
            }
            self?.showMovieDetails(movieID: movieID, in: navigationController)
        }
        
        let rootView = WatchListView(viewModel: viewModel)
        let hostingViewController = UIHostingController(rootView: rootView)
        hostingViewController.title = "WatchList"
        
        navigationController.viewControllers = [hostingViewController]
        navigationController.tabBarItem = UITabBarItem(title: "WatchList", image: UIImage(systemName: "bookmark.fill"), tag: 1)
        
        return navigationController
    }
    
    private func showMovieDetails(movieID: Int, in navigationController: UINavigationController) {
        let viewModel = MovieDetailsViewModel(movieID: movieID, moviesRepository: appDependencies.moviesRepository, watchListRepository: appDependencies.watchListRepository)
        
        let rootView = MovieDetailsView(viewModel: viewModel)
        let hostingController = UIHostingController(rootView: rootView)
        hostingController.title = "Details"
        
        navigationController.pushViewController(hostingController, animated: true)
    }
}


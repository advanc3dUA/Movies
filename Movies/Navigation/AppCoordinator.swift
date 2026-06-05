//
//  AppCoordinator.swift
//  Movies
//
//  Created by Yuriy Gudimov on 05.06.26.
//

import UIKit
import SwiftUI

final class AppCoordinator {
    private let tabBarController = UITabBarController()
    
    func start() -> UIViewController {
        let moviesViewController = makeMoviesRootViewController()
        let watchListViewController = makeWatchListRootViewController()
        
        tabBarController.viewControllers = [moviesViewController, watchListViewController]
        
        return tabBarController
    }
    
    private func makeMoviesRootViewController() -> UIViewController {
        let rootView = MoviesListView()
        let hostingController = UIHostingController(rootView: rootView)
        hostingController.title = "Movies"
        
        let navigationController = UINavigationController(rootViewController: hostingController)
        navigationController.tabBarItem = UITabBarItem(title: "Movies", image: UIImage(systemName: "film"), tag: 0)
        
        return navigationController
    }
    
    private func makeWatchListRootViewController() -> UIViewController {
        let rootView = WatchListView()
        let hostingViewController = UIHostingController(rootView: rootView)
        hostingViewController.title = "WatchList"
        
        let navigationController = UINavigationController(rootViewController: hostingViewController)
        navigationController.tabBarItem = UITabBarItem(title: "WatchList", image: UIImage(systemName: "star.fill"), tag: 1)
        
        return navigationController
    }
}


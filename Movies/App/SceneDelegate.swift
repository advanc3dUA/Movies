//
//  SceneDelegate.swift
//  Movies
//
//  Created by Yuriy Gudimov on 05.06.26.
//

import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    var window: UIWindow?
    private var appCoordinator: AppCoordinator?

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        guard let windowScene = (scene as? UIWindowScene) else { return }
        
        let window = UIWindow(windowScene: windowScene)
        let dependencies = AppDependencies()
        let appCoordinator = AppCoordinator(appDependencies: dependencies)
        
        window.rootViewController = appCoordinator.start()
        self.window = window
        self.appCoordinator = appCoordinator
        
        window.makeKeyAndVisible()
    }
}


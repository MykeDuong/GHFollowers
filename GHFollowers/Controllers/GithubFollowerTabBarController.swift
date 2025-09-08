//
//  GithubFollowerTabBarController.swift
//  GHFollowers
//
//  Created by Minh Duong on 9/7/25.
//

import UIKit

class GithubFollowerTabBarController: UITabBarController {
    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
        configureNavigationBar()
    }
    
    private func configure(){
        let appearance = UITabBar.appearance()
        appearance.tintColor = .systemGreen
        appearance.backgroundColor = .systemBackground
        viewControllers = [createSearchNavigationController(), createFavoriteListNavigationController()]
    }

    private func createSearchNavigationController() -> UINavigationController {
        let searchViewController = SearchViewController()
        searchViewController.title = "Search"
        searchViewController.tabBarItem = UITabBarItem(tabBarSystemItem: .search, tag: 0)
        
        return UINavigationController(rootViewController: searchViewController)
    }
    
    private func createFavoriteListNavigationController() -> UINavigationController {
        let favoriteListViewController = FavoriteListViewController()
        favoriteListViewController.title = "Favorites"
        favoriteListViewController.tabBarItem = UITabBarItem(tabBarSystemItem: .favorites, tag: 1)
        
        return UINavigationController(rootViewController: favoriteListViewController)
    }
    
    private func configureNavigationBar() {
        let appearance = UINavigationBar.appearance()
        appearance.tintColor = .systemGreen
    }

}

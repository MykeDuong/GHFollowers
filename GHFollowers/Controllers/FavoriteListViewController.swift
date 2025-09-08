//
//  FavoriteListViewController.swift
//  GHFollowers
//
//  Created by Minh Duong on 9/6/25.
//

import UIKit

class FavoriteListViewController: UIViewController {
    
    let favoriteTableView = UITableView()
    var favorites: [Follower] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBlue
        configureViewController()
        configureTableView()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        getFavorites()
    }
    
    func configureViewController() {
        view.backgroundColor = .systemBackground
        title                = "Favorites"
        navigationController?.navigationBar.prefersLargeTitles = true
    }
    
    private func configureTableView() {
        view.addSubview(favoriteTableView)
        
        favoriteTableView.translatesAutoresizingMaskIntoConstraints = false
        favoriteTableView.frame     = view.bounds
        favoriteTableView.rowHeight = 80
        favoriteTableView.register(FavoriteCell.self, forCellReuseIdentifier: FavoriteCell.reuseID)
        
        favoriteTableView.delegate   = self
        favoriteTableView.dataSource = self
        
    }
    
    func getFavorites() {
        PersistenceManager.retrieveFavorites { [weak self] result in
            guard let self = self else {
                return
            }
            switch result {
            case .success(let favorites):
                if (favorites.count == 0) {
                    showEmptyStateView(with: "No favorites?\nAdd one on the follower screen!", in: self.view)
                } else {
                    self.favorites = favorites
                    DispatchQueue.main.async {
                        self.favoriteTableView.reloadData()
                        self.view.bringSubviewToFront(self.favoriteTableView)
                    }
                }
            case .failure(let error):
                self.presentAlertOnMainThread(title: "Something went wrong", message: error.rawValue, buttonTitle: "Back")
            }
        }
    }

}

extension FavoriteListViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return favorites.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = favoriteTableView.dequeueReusableCell(withIdentifier: FavoriteCell.reuseID) as! FavoriteCell
        let favorite = favorites[indexPath.row]
        cell.set(favorite: favorite)
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let follower = favorites[indexPath.row]
        let destinationVC = FollowerListViewController()
        destinationVC.username = follower.login
        destinationVC.title    = follower.login
        navigationController?.pushViewController(destinationVC, animated: true)
    }
    
    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        guard editingStyle == .delete else { return }
        let favorite = favorites[indexPath.row]
        
        PersistenceManager.updateWith(favorite: favorite, actionType: .remove) { [weak self] error in
            guard let self = self else { return }
            guard let error = error else {
                self.favorites.remove(at: indexPath.row)
                DispatchQueue.main.async {[weak self] in
                    guard let self = self else { return }
                    self.favoriteTableView.deleteRows(at: [indexPath], with: .left)
                }
                return
            }
            self.presentAlertOnMainThread(title: "Unable to remove favorite", message: error.rawValue, buttonTitle: "Back")
            
            
        }
    }
}

//
//  FollowerListViewController.swift
//  GHFollowers
//
//  Created by Minh Duong on 9/6/25.
//

import UIKit

class FollowerListViewController: UIViewController {
    
    enum Section {
        case main
    }
    
    var username: String!
    var followerCollectionView: UICollectionView!
    var dataSource: UICollectionViewDiffableDataSource<Section, Follower>!
    var isSearching = false
    var isLoadingMoreFollowers = false

    var followers: [Follower] = []
    var filteredFollowers: [Follower] = []
    var page: Int = 1
    var hasMoreFollower = true
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configureViewController()
        configureSearchController()
        configurefollowerCollectionView()
        getFollowers(username: username, page: page)
        configureDataSource()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(false, animated: true)
    }
    
    private func configureViewController() {
        view.backgroundColor = .systemBackground
        navigationController?.navigationBar.prefersLargeTitles = true
        navigationItem.rightBarButtonItem = UIBarButtonItem(barButtonSystemItem: .add, target: self, action: #selector(handleAddButton))
    }
    
    @objc func handleAddButton() {
        AppLogger.logUI("Add button tapped")
        self.showLoadingView()
        NetworkManager.shared.getUserInfo(for: username) { [weak self] result in
            guard let self = self else { return }
            switch result {
            case .success(let user):
                let favorite = Follower(login: user.login, avatarUrl: user.avatarUrl)
                
                PersistenceManager.updateWith(favorite: favorite, actionType: .add) { [weak self] error in
                    guard let self = self else { return }
                    guard let error = error else {
                        self.presentAlertOnMainThread(title: "Success!", message: "You have successfully favorite this user! 🎉", buttonTitle: "Hooray!")
                        return
                    }
                    self.presentAlertOnMainThread(title: "Something went wrong", message: error.rawValue, buttonTitle: "Back")
                }
            case .failure(let error):
                self.presentAlertOnMainThread(title: "Something went wrong", message: error.rawValue, buttonTitle: "Back")
            }
            self.dismissLoadingView()
        }
    }
    
    private func configureSearchController() {
        let searchController                       = UISearchController()
        searchController.searchResultsUpdater      = self
        searchController.searchBar.delegate        = self
        searchController.searchBar.placeholder     = "Search for a follower"
        navigationItem.searchController            = searchController
        navigationItem.hidesSearchBarWhenScrolling = false
    }

    private func configurefollowerCollectionView() {
        followerCollectionView = UICollectionView(frame: view.bounds, collectionViewLayout: UICollectionViewFlowLayout())
        view.addSubview(followerCollectionView)
        followerCollectionView.delegate = self
        followerCollectionView?.backgroundColor = .systemBackground
        followerCollectionView.register(FollowerCell.self, forCellWithReuseIdentifier: FollowerCell.reuseID)
        followerCollectionView.collectionViewLayout = UIHelper.createThreeColumnFlowLayout(in: view)
    }
    
    private func getFollowers(username: String, page: Int) {
        self.isLoadingMoreFollowers = true
        showLoadingView()
        AppLogger.logNetwork("getFollowers called with page = \(page)")
        
        Task {
            do {
                let newFollowers = try await NetworkManager.shared.getFollowers(for: username, page: page)
                if newFollowers.count < NetworkManager.shared.perPageFollower {
                    self.hasMoreFollower = false
                }
                self.followers.append(contentsOf: newFollowers.filter { !self.followers.contains($0) })
                self.dismissLoadingView()
                if self.followers.isEmpty {
                    self.showEmptyStateView(with: "This user does not have any follower. Please follow them 😊", in: self.view)
                } else {
                    self.updateData(on: followers)
                }
            } catch {
                if let error = error as? GithubFollowerError {
                    self.presentAlertOnMainThread(title: "Network Error", message: error.rawValue, buttonTitle: "OK")
                } else {
                    self.presentAlertOnMainThread(title: "Network Error", message: "Something went wrong. Please try again later.", buttonTitle: "OK")
                }
                
            }
            self.isLoadingMoreFollowers = false
        }
    }
    
    private func configureDataSource() {
        dataSource = UICollectionViewDiffableDataSource<Section, Follower>(collectionView: followerCollectionView, cellProvider: { followerCollectionView, indexPath, follower in
            let cell = followerCollectionView.dequeueReusableCell(withReuseIdentifier: FollowerCell.reuseID, for: indexPath) as! FollowerCell
            cell.set(follower: follower)
            
            return cell
        })
    }
    
    private func updateData(on followers: [Follower]) {
        var snapshot = NSDiffableDataSourceSnapshot<Section, Follower>()
        snapshot.appendSections([.main])
        snapshot.appendItems(followers)
        DispatchQueue.main.async { [weak self] in
            self?.dataSource.apply(snapshot, animatingDifferences: true)
            AppLogger.logUI("Follower Collection View updated")
        }
    }
}

extension FollowerListViewController: UICollectionViewDelegate {
    
    func scrollViewDidEndDragging(_ scrollView: UIScrollView, willDecelerate decelerate: Bool) {
        let offsetY       = scrollView.contentOffset.y
        let contentHeight = scrollView.contentSize.height
        let height        = scrollView.frame.size.height
        
        if offsetY > contentHeight - height {
            guard hasMoreFollower, !isLoadingMoreFollowers else {
                return
            }
            AppLogger.logNetwork("Pulling more followers")
            page += 1;
            getFollowers(username: username, page: page)
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let activeFollowerArray = isSearching ? filteredFollowers : followers
        let follower = activeFollowerArray[indexPath.item]
        
        let destinationViewController = UserInfoViewController()
        destinationViewController.username = follower.login
        destinationViewController.delegate = self
        let destinationNavigationController = UINavigationController(rootViewController: destinationViewController)
        present(destinationNavigationController, animated: true)
    }
}

extension FollowerListViewController: UISearchResultsUpdating, UISearchBarDelegate {
    func updateSearchResults(for searchController: UISearchController) {
        guard let filter = searchController.searchBar.text, !filter.isEmpty else {
            filteredFollowers.removeAll()
            updateData(on: followers)
            isSearching = false
            return
        }
        
        isSearching = true
        
        filteredFollowers = followers.filter{ $0.login.lowercased().contains(filter.lowercased()) }
        updateData(on: filteredFollowers)
    }
    
    func searchBarCancelButtonClicked(_ searchBar: UISearchBar) {
        AppLogger.logUI("Search cancelled")
        isSearching = false
        updateData(on: followers)
    }
}

extension FollowerListViewController: UserInfoViewControllerDelegate {
    func didRequestFollowers(for username: String) {
        AppLogger.logUI("New follower list requested")
        self.username = username
        title         = username
        page          = 1
        followers.removeAll()
        filteredFollowers.removeAll()
        followerCollectionView.setContentOffset(.zero, animated: true)
        followerCollectionView.scrollToItem(at: IndexPath(item: 0, section: 0), at: .top, animated: true)
        getFollowers(username: username, page: page)
    }
}

//
//  UserInfoViewController.swift
//  GHFollowers
//
//  Created by Minh Duong on 9/7/25.
//

import UIKit

protocol UserInfoViewControllerDelegate: AnyObject {
    func didRequestFollowers(for username: String)
}

class UserInfoViewController: UIViewController {
    let padding: CGFloat    = 20
    let itemHeight: CGFloat = 140
    
    let headerView  = UIView()
    let itemViewOne = UIView()
    let itemViewTwo = UIView()
    let dateLabel   = GithubFollowerBodyLabel(textAlignment: .center)

    var username: String!
    weak var delegate: UserInfoViewControllerDelegate?

    override func viewDidLoad() {
        super.viewDidLoad()
        configureViewController()
        layoutUI()
        getUserInfo()
    }
    
    private func configureViewController() {
        view.backgroundColor = .systemBackground
        let doneButton       = UIBarButtonItem(barButtonSystemItem: .done, target: self, action: #selector(dismissViewController))
        navigationItem.rightBarButtonItem = doneButton
        AppLogger.logUI("Showing user \(username!)")
    }
    
    func layoutUI() {
        let subviews = [
            headerView,
            itemViewOne,
            itemViewTwo,
            dateLabel,
        ]
        subviews.forEach { itemView in
            itemView.translatesAutoresizingMaskIntoConstraints = false
            view.addSubview(itemView)
            
            NSLayoutConstraint.activate([
                itemView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: padding),
                itemView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -padding),
            ])
        }
        
        NSLayoutConstraint.activate([
            headerView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            headerView.heightAnchor.constraint(equalToConstant: 180),
            
            itemViewOne.topAnchor.constraint(equalTo: headerView.bottomAnchor, constant: padding),
            itemViewOne.heightAnchor.constraint(equalToConstant: itemHeight),
            
            itemViewTwo.topAnchor.constraint(equalTo: itemViewOne.bottomAnchor, constant: padding),
            itemViewTwo.heightAnchor.constraint(equalToConstant: itemHeight),
            
            dateLabel.topAnchor.constraint(equalTo: itemViewTwo.bottomAnchor, constant: padding),
            dateLabel.heightAnchor.constraint(equalToConstant: 18),
        ])
    }
    
    private func add(viewController: UIViewController, to containerView: UIView) {
        addChild(viewController)
        containerView.addSubview(viewController.view)
        viewController.view.frame = containerView.bounds
        viewController.didMove(toParent: self)
    }
    
    @objc func dismissViewController() {
        dismiss(animated: true)
    }
    
    private func getUserInfo() {
        NetworkManager.shared.getUserInfo(for: username) { [weak self] result in
            guard let self = self else { return }
            
            switch result {
            case .success(let userInfo):
                DispatchQueue.main.async { [weak self] in
                    guard let self = self else { return }
                    configureUIElements(with: userInfo)
                }
            case .failure(let error):
                self.presentAlertOnMainThread(title: "Something went wrong", message: error.rawValue, buttonTitle: "OK")
            }
        }
    }
    
    func configureUIElements(with user: User) {
        let repoInfoViewController = GithubFollowerRepoItemViewController(user: user, delegate: self)
        let followerInfoViewController = GithubFollowerFollowerItemViewController(user: user, delegate: self)
        self.add(viewController: UserInfoHeaderViewController(user: user), to: headerView)
        self.add(viewController: repoInfoViewController, to: itemViewOne)
        self.add(viewController: followerInfoViewController, to: itemViewTwo)
        self.dateLabel.text = "GitHub user since \(user.createdAt.convertToDisplayFormat())"
    }

}

extension UserInfoViewController: ItemInfoRepoViewControllerDelegate, ItemInfoFollowerViewControllerDelegate {
    func didTapGithubProfile(for user: User) {
        AppLogger.logUI("Github Profile button tapped")
        guard let url = URL(string: user.htmlUrl) else {
            self.presentAlertOnMainThread(title: "Invalid URL", message: "The URL attached to this user is invalid", buttonTitle: "Back")
            return
        }
        presentSafariViewCotroller(with: url)
    }
    
    func didTapGetFollowers(for user: User) {
        AppLogger.logUI("Get Followers button tapped")
        dismiss(animated: true)
        delegate?.didRequestFollowers(for: user.login)
    }
}

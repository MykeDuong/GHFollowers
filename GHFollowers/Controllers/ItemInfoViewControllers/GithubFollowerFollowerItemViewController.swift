//
//  GithubFollowerFollowerItemViewController.swift
//  GHFollowers
//
//  Created by Minh Duong on 9/7/25.
//

import Foundation

protocol ItemInfoFollowerViewControllerDelegate: AnyObject {
    func didTapGetFollowers(for user: User)
}


class GithubFollowerFollowerItemViewController: GithubFollowerItemInfoViewController {
    weak var delegate: ItemInfoFollowerViewControllerDelegate?
    
    init(user: User, delegate: ItemInfoFollowerViewControllerDelegate) {
        super.init(user: user)
        self.delegate = delegate
    }
    
    @MainActor required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configureItems()
    }
    
    private func configureItems() {
        itemInfoViewOne.set(itemInfoType: .followers, withCount: user.followers)
        itemInfoViewTwo.set(itemInfoType: .following, withCount: user.following)
        actionButton.set(backgroundColor: .systemGreen, title: "Get Followers")
    }
    
    override func handleActionButton() {
        guard user.followers != 0 else {
            presentAlertOnMainThread(title: "No follower", message: "This user has no followers 😔", buttonTitle: "Back")
            return
        }
        delegate?.didTapGetFollowers(for: user)
    }
}

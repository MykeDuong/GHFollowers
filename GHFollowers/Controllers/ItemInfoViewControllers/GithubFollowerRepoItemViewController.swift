//
//  GithubFollowerRepoItemViewController.swift
//  GHFollowers
//
//  Created by Minh Duong on 9/7/25.
//

import Foundation

protocol ItemInfoRepoViewControllerDelegate: AnyObject {
    func didTapGithubProfile(for user: User)
}

class GithubFollowerRepoItemViewController: GithubFollowerItemInfoViewController {
    weak var delegate: ItemInfoRepoViewControllerDelegate?
    
    init(user: User, delegate: ItemInfoRepoViewControllerDelegate) {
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
        itemInfoViewOne.set(itemInfoType: .repos, withCount: user.publicRepos)
        itemInfoViewTwo.set(itemInfoType: .gists, withCount: user.publicGists)
        actionButton.set(backgroundColor: .systemPurple, title: "Github Profile")
    }
    
    override func handleActionButton() {
        delegate?.didTapGithubProfile(for: user)
    }
}

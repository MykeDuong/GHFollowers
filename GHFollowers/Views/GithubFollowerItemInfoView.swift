//
//  GithubFollowerItemInfoView.swift
//  GHFollowers
//
//  Created by Minh Duong on 9/7/25.
//

import UIKit

enum ItemInfoType {
    case repos, gists, followers, following
}

class GithubFollowerItemInfoView: UIView {

    let symbolImageView = UIImageView()
    let titleLabel      = GithubFollowerTitleLabel(textAlignment: .left, fontSize: 14)
    let countLabel      = GithubFollowerTitleLabel(textAlignment: .left, fontSize: 14)
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        configure()
    }
    
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func configure() {
        addSubview(symbolImageView)
        addSubview(titleLabel)
        addSubview(countLabel)
        
        symbolImageView.translatesAutoresizingMaskIntoConstraints = false
        symbolImageView.contentMode = .scaleAspectFill
        symbolImageView.tintColor   = .label
        
        NSLayoutConstraint.activate([
            symbolImageView.topAnchor.constraint(equalTo: self.topAnchor),
            symbolImageView.leadingAnchor.constraint(equalTo: self.leadingAnchor),
            symbolImageView.widthAnchor.constraint(equalToConstant: 20),
            symbolImageView.heightAnchor.constraint(equalToConstant: 20),
            
            titleLabel.centerYAnchor.constraint(equalTo: symbolImageView.centerYAnchor),
            titleLabel.leadingAnchor.constraint(equalTo: symbolImageView.trailingAnchor, constant: 12),
            titleLabel.trailingAnchor.constraint(equalTo: self.trailingAnchor),
            titleLabel.heightAnchor.constraint(equalToConstant: 18),
            
            countLabel.topAnchor.constraint(equalTo: symbolImageView.bottomAnchor, constant: 4),
            countLabel.leadingAnchor.constraint(equalTo: self.leadingAnchor),
            countLabel.trailingAnchor.constraint(equalTo: self.trailingAnchor),
            countLabel.heightAnchor.constraint(equalToConstant: 18),
        ])
    }
    
    func set(itemInfoType: ItemInfoType, withCount count: Int) {
        countLabel.text = String(count)
        
        switch (itemInfoType) {
        case .repos:
            symbolImageView.image = UIImage(systemName: SFSymbol.repos)
            titleLabel.text       = "Public repos"
        case .gists:
            symbolImageView.image = UIImage(systemName: SFSymbol.gists)
            titleLabel.text       = "Public gists"
        case .followers:
            symbolImageView.image = UIImage(systemName: SFSymbol.followers)
            titleLabel.text       = "Followers"
        case .following:
            symbolImageView.image = UIImage(systemName: SFSymbol.following)
            titleLabel.text       = "Following"
        }
    }
}

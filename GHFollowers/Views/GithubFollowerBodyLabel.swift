//
//  GithubFollowerBodyLabel.swift
//  GHFollowers
//
//  Created by Minh Duong on 9/6/25.
//

import UIKit

class GithubFollowerBodyLabel: UILabel {

    override init(frame: CGRect) {
        super.init(frame: frame)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    init(textAlignment: NSTextAlignment) {
        super.init(frame: .zero)
        self.textAlignment                = textAlignment
        self.font                         = UIFont.preferredFont(forTextStyle: .body)
        adjustsFontForContentSizeCategory = true
        configure()
    }

    private func configure() {
        textColor                                 = .secondaryLabel
        adjustsFontSizeToFitWidth                 = true
        minimumScaleFactor                        = 0.75
        lineBreakMode                             = .byWordWrapping
        translatesAutoresizingMaskIntoConstraints = false
    }
}

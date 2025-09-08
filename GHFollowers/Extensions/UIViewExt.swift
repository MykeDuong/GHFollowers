//
//  UIViewExt.swift
//  GHFollowers
//
//  Created by Minh Duong on 9/7/25.
//

import UIKit

extension UIView {
    func addSubviews(_ views: UIView...) {
        for view in views {
            addSubview(view)
        }
    }
}

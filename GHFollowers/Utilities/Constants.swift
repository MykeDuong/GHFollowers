//
//  Constants.swift
//  GHFollowers
//
//  Created by Minh Duong on 9/7/25.
//

import UIKit

enum SFSymbol {
    static let location  = "mappin.and.ellipse"
    static let repos     = "folder"
    static let gists     = "text.alignleft"
    static let followers = "heart"
    static let following = "person.2"
}

enum Images {
    static let githubLogo        = "gh-logo"
    static let avatarPlaceholder = "avatar-placeholder"
    static let emptyStateLogo    = "empty-state-logo"
}

enum ScreenSize {
    static let width     = UIScreen.main.bounds.width
    static let height    = UIScreen.main.bounds.height
    static let maxLength = max(ScreenSize.width, ScreenSize.height)
    static let minLength = max(ScreenSize.width, ScreenSize.height)
}

enum DeviceType {
    static let idiom     = UIDevice.current.userInterfaceIdiom
    
}

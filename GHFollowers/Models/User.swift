//
//  User.swift
//  GHFollowers
//
//  Created by Minh Duong on 9/6/25.
//

import Foundation

struct User: Codable {
    let login: String
    let avatarUrl: String
    var name: String?
    var location: String?
    var bio: String?
    let publicRepos: Int
    let publicGists: Int
    var blog: String?
    let htmlUrl: String
    let following: Int
    let followers: Int
    let createdAt: String
}



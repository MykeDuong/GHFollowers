//
//  GithubFollowerError.swift
//  GHFollowers
//
//  Created by Minh Duong on 9/7/25.
//

import Foundation

enum GithubFollowerError: String, Error {
    case invalidUsername          = "This username created an invalid URL. Please try again."
    case unableToComplete         = "Unable to complete your request. Please check your internet connection."
    case invalidResponse          = "Invalid response from the server. Please try again."
    case invalidData              = "The data received from the server is invalid. Please try again."
    case unableToSaveFavorite     = "Unable to save the favorite list. Please try again later."
    case unableToRetrieveFavorite = "Unable to retrieve the favorite list. Please try again later."
    case alreadyInFavorite        = "User already in the favorite list"
}

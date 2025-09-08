//
//  PersistenceManager.swift
//  GHFollowers
//
//  Created by Minh Duong on 9/7/25.
//

import Foundation

enum PersistenceActionType {
    case add, remove
}

enum PersistenceManager {
    static private let defaults = UserDefaults.standard
    
    enum Keys {
        static let favorites = "favorites"
    }
    
    static func updateWith(favorite: Follower, actionType: PersistenceActionType, completed: @escaping (GithubFollowerError?) -> Void) {
        retrieveFavorites { result in
            switch result {
            case .success(let favorites):
                var retrievedFavorites = favorites
                switch (actionType) {
                case .add:
                    guard !favorites.contains(favorite) else {
                        completed(.alreadyInFavorite)
                        return
                    }
                    retrievedFavorites.append(favorite)
                case .remove:
                    retrievedFavorites = favorites.filter { $0.login != favorite.login }
                }
                
                completed(save(favorites: retrievedFavorites))
                
            case .failure(let error):
                completed(error)
            }
        }
        
    }
    
    static func retrieveFavorites(completed: @escaping (Result<[Follower], GithubFollowerError>) -> Void) {
        guard let favoritesData = defaults.object(forKey: Keys.favorites) as? Data else {
            return completed(.success([]))
        }
        
        do {
            let decoder = JSONDecoder()
            let favorites = try decoder.decode([Follower].self, from: favoritesData)
            completed(.success(favorites))
        } catch {
            AppLogger.logDatabase("Error retrieving favorites from UserDefaults: \(error.localizedDescription)")
            completed(.failure(.unableToRetrieveFavorite))
        }
    }
    
    static func save(favorites: [Follower]) -> GithubFollowerError? {
        do {
            let encoder = JSONEncoder()
            let encodedFavorites = try encoder.encode(favorites)
            defaults.set(encodedFavorites, forKey: Keys.favorites)
        } catch {
            AppLogger.logDatabase("Error retrieving favorites from UserDefaults: \(error.localizedDescription)")
            return .unableToSaveFavorite
        }
        return nil
    }
}

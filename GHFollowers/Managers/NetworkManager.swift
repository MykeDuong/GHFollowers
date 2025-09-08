//
//  NetworkManager.swift
//  GHFollowers
//
//  Created by Minh Duong on 9/6/25.
//

import UIKit

class NetworkManager {
    static let shared = NetworkManager()
    private let baseGithubUrl = "https://api.github.com/"
    let perPageFollower = 100
    let cache = NSCache<NSString, UIImage>()
    let decoder = JSONDecoder()
    
    private init() {
        decoder.keyDecodingStrategy = .convertFromSnakeCase
    }
    
    func getFollowers(for username: String, page: Int) async throws -> [Follower] {
        let endpoint = baseGithubUrl + "users/\(username)/followers?per_page=\(perPageFollower)&page=\(page)"
        
        guard let url = URL(string: endpoint) else {
            throw GithubFollowerError.invalidUsername
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let response = response as? HTTPURLResponse, response.statusCode == 200 else {
            throw GithubFollowerError.invalidResponse
        }
        
        do {
            return try decoder.decode([Follower].self, from: data)
        } catch {
            throw GithubFollowerError.invalidData
        }
    }
    
    func getUserInfo(for username: String, completed: @escaping (Result<User, GithubFollowerError>) -> Void) {
        let endpoint = baseGithubUrl + "users/\(username)"
        
        guard let url = URL(string: endpoint) else {
            completed(.failure(.invalidUsername))
            return
        }
        
        let task = URLSession.shared.dataTask(with: url) { [weak self] data, response, error in
            guard let self = self else {
                completed(.failure(.invalidResponse))
                return
            }
            
            if let _ = error {
                completed(.failure(.unableToComplete))
                return
            }
            
            guard let response = response as? HTTPURLResponse, response.statusCode == 200 else {
                completed(.failure(.invalidResponse))
                return
            }
            
            guard let data = data else {
                completed(.failure(.invalidData))
                return
            }
            
            do {
                let user = try self.decoder.decode(User.self, from: data)
                completed(.success(user))
                return
            } catch {
                AppLogger.error("Decode process failed for username \(username): \(error.localizedDescription)")
                completed(.failure(.invalidData))
                return
            }
        }
        
        task.resume()
        
        
    }
}

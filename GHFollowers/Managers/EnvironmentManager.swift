//
//  EnvironmentManager.swift
//  GHFollowers
//
//  Created by Minh Duong on 9/7/25.
//

import Foundation

protocol EnvironmentManager : AnyObject {
    func get(key: String) -> String;
}

class DebugEnvironmentManager: EnvironmentManager {
    var dict: NSDictionary!
    init() {
        guard let filePath = Bundle.main.path(forResource: "DEBUG-keys", ofType: "plist"), let plist = NSDictionary(contentsOfFile: filePath) else {
            fatalError("Cannot access DEBUG-keys")
        }
        self.dict = plist
    }
    
    func get(key: String) -> String {
        return dict.object(forKey: key) as? String ?? ""
    }
}

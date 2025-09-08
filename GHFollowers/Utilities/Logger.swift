//
//  Logger.swift
//  GHFollowers
//
//  Created by Minh Duong on 9/7/25.
//

import os.log
import Foundation

struct AppLogger {
    // MARK: Subsystem
    private static let subsystem = Bundle.main.bundleIdentifier ?? "com.MykeDuong.GHFollower"
    
    // MARK: Categories
    static let general          = OSLog(subsystem: subsystem, category: "general")
    static let ui               = OSLog(subsystem: subsystem, category: "ui")
    static let network          = OSLog(subsystem: subsystem, category: "network")
    static let database         = OSLog(subsystem: subsystem, category: "database")
    static let authentication   = OSLog(subsystem: subsystem, category: "authentication")
    static let lifecycle        = OSLog(subsystem: subsystem, category: "lifecycle")
    
    // MARK: Convenience method

    static func info(_ message: String, log: OSLog = AppLogger.general) {
        os_log("%{public}@", log: log, type: .info, message)
    }
    
    static func debug(_ message: String, log: OSLog = AppLogger.general) {
        os_log("%{public}@", log: log, type: .debug, message)
    }

    static func error(_ message: String, log: OSLog = AppLogger.general) {
        os_log("%{public}@", log: log, type: .error, message)
    }
    
    static func fault(_ message: String, log: OSLog = AppLogger.general) {
        os_log("%{public}@", log: log, type: .fault, message)
    }
    
    // MARK: Custom type
    static func log(_ message: String, log: OSLog = AppLogger.general, type: OSLogType = .default) {
        os_log("%{public}@", log: log, type: type, message)
    }
    
    // MARK: Category-specific methods
    static func logUI(_ message: String, type: OSLogType = .debug) {
        os_log("%{public}@", log: ui, type: type, message)
    }
    
    static func logNetwork(_ message: String, type: OSLogType = .debug) {
        os_log("%{public}@", log: network, type: type, message)
    }
    
    static func logDatabase(_ message: String, type: OSLogType = .debug) {
        os_log("%{public}@", log: database, type: type, message)
    }
    
    static func logAuthentication(_ message: String, type: OSLogType = .debug) {
        os_log("%{public}@", log: authentication, type: type, message)
    }
    
    static func logLifecycle(_ message: String, type: OSLogType = .debug) {
        os_log("%{public}@", log: lifecycle, type: type, message)
    }
}

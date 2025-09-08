//
//  DateExt.swift
//  GHFollowers
//
//  Created by Minh Duong on 9/7/25.
//

import Foundation

extension Date {
    func convertToMonthYearDateFormat() -> String {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "MMM yyyy"
        return dateFormatter.string(from: self)
    }
}

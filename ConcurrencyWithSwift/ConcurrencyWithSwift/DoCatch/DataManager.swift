//
//  DataManager.swift
//  ConcurrencyWithSwift
//
//  Created by Stefan Bayne on 11/21/22.
//

import Foundation

/// Uses sample data to compare optional, Result, and throwing error handling without a network request.
///
/// - Author: Stefan Bayne
/// - Since: 2022-11-21
struct DoCatchDataManager {
    var isActive = true

    func titleWithTuple() -> (title: String?, error: Error?) {
        if isActive {
            return ("First Title", nil)
        } else {
            return (nil, URLError(.badURL))
        }
    }

    func titleAsResult() -> Result<String, Error> {
        Result { try titleOrThrow() }
    }

    func titleOrThrow() throws -> String {
        guard isActive else {
            throw URLError(.badURL)
        }
        return "Last Text"
    }
}

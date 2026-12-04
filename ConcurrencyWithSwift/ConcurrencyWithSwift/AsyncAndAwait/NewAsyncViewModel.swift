//
//  NewAsyncViewModel.swift
//  ConcurrencyWithSwift
//
//  Created by Stefan Bayne on 11/21/22.
//

import SwiftUI

/// Publishes the example's progress on the main actor across two cancellable waits.
///
/// - Author: Stefan Bayne
/// - Since: 2022-11-21
@MainActor
final class AsyncAwaitViewModelDeepDive: ObservableObject {
    @Published private(set) var steps: [String] = []

    @Published private(set) var isRunning = false

    func runExample() async {
        isRunning = true
        defer { isRunning = false }
        do {
            steps = ["Started"]
            try await Task.sleep(for: .seconds(2))
            steps.append("After the first await")
            try await Task.sleep(for: .seconds(2))
            steps.append("After the second await")
        } catch {
            // Leaving the lesson cancels the remaining steps.
        }
    }
}

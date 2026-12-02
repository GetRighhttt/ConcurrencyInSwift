//
//  NewAsyncViewModel.swift
//  ConcurrencyWithSwift
//
//  Created by Stefan Bayne on 11/21/22.
//

import SwiftUI

@MainActor
final class AsyncAwaitViewModelDeepDive: ObservableObject {
    @Published private(set) var steps: [String] = []

    func runExample() async throws {
        steps = ["Started"]
        try await Task.sleep(for: .seconds(2))
        steps.append("After the first await")
        try await Task.sleep(for: .seconds(2))
        steps.append("After the second await")
    }
}

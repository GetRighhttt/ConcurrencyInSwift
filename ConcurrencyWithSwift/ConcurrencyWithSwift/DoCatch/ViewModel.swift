//
//  ViewModel.swift
//  ConcurrencyWithSwift
//
//  Created by Stefan Bayne on 11/21/22.
//

import Combine
import Foundation

/// Runs the error-handling calls and formats their results for the lesson.
///
/// - Author: Stefan Bayne
/// - Since: 2022-11-21
@MainActor
final class DoCatchViewModel: ObservableObject {
    @Published private(set) var output: String?

    func fetchTitle() {
        let unavailableData = DoCatchDataManager(isActive: false)
        let availableData = DoCatchDataManager()

        // The first failure becomes nil, so the second call still runs.
        let optionalTitle = try? unavailableData.titleOrThrow()
        do {
            let title = try availableData.titleOrThrow()
            output = "try? returned \(optionalTitle ?? "nil")\ntry returned \(title)"
        } catch {
            output = error.localizedDescription
        }
    }
}

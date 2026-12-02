//
//  ViewModel.swift
//  ConcurrencyWithSwift
//
//  Created by Stefan Bayne on 11/21/22.
//

import Combine
import Foundation

@MainActor
final class DoCatchViewModel: ObservableObject {
    @Published private(set) var text = "Tap to run"

    func fetchTitle() {
        let unavailableData = DoCatchDataManager(isActive: false)
        let availableData = DoCatchDataManager()

        // The first failure becomes nil, so the second call still runs.
        let optionalTitle = try? unavailableData.titleOrThrow()
        do {
            let title = try availableData.titleOrThrow()
            text = "try? returned \(optionalTitle ?? "nil")\ntry returned \(title)"
        } catch {
            text = error.localizedDescription
        }
    }
}

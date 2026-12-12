//
//  TasksInDepth.swift
//  ConcurrencyInSwift
//
//  Created by Stefan Bayne on 11/22/22.
//

import SwiftUI

/// Records the task priorities reported at runtime and starts both photo requests before awaiting their results.
///
/// - Author: Stefan Bayne
/// - Since: 2022-11-22
@MainActor
final class TasksViewModel: ObservableObject {
    struct PriorityObservation: Identifiable {
        let id: String
        let priority: TaskPriority

        var label: String {
            switch priority {
            case .high: "High"
            case .medium: "Medium"
            case .low: "Low"
            case .background: "Background"
            default: "Raw value \(priority.rawValue)"
            }
        }
    }

    @Published private(set) var images: [UIImage] = []
    @Published private(set) var errorMessage: String?
    @Published private(set) var observations: [PriorityObservation] = []

    func runExample() async {
        if observations.isEmpty {
            observations = await collectTaskPriorities()
        }
        errorMessage = nil
        do {
            async let first = DataManager(photoID: 10).downloadWithAsyncAwait()
            async let second = DataManager(photoID: 20).downloadWithAsyncAwait()
            let loadedImages = try await [first, second]
            try Task.checkCancellation()
            images = loadedImages
        } catch {
            if !Task.isCancelled {
                errorMessage = error.localizedDescription
            }
        }
    }

    private func collectTaskPriorities() async -> [PriorityObservation] {
        await withTaskGroup(of: PriorityObservation.self) { group in
            group.addTask(priority: .low) {
                PriorityObservation(id: "Low request", priority: Task.currentPriority)
            }
            group.addTask(priority: .high) {
                PriorityObservation(id: "High request", priority: Task.currentPriority)
            }
            var results: [PriorityObservation] = []
            for await observation in group {
                results.append(observation)
            }
            return results
        }
    }
}

/// Displays task priorities separately from the results of the parallel downloads.
struct TasksInDepth: View {
    @StateObject private var viewModel = TasksViewModel()
    @State private var attempt = 0

    var body: some View {
        List {
            Section {
                ForEach(viewModel.observations) { observation in
                    LabeledContent(observation.id, value: observation.label)
                }
            } header: {
                Text("Observed priorities")
            } footer: {
                Text("Task priority does not determine completion order.")
            }

            Section {
                if let error = viewModel.errorMessage {
                    Text(error).foregroundStyle(.secondary)
                    Button("Try again") { attempt += 1 }
                } else if viewModel.images.isEmpty {
                    ProgressView("Downloading photos")
                } else {
                    ForEach(viewModel.images.indices, id: \.self) { index in
                        Image(uiImage: viewModel.images[index])
                            .resizable()
                            .scaledToFit()
                            .accessibilityLabel("Downloaded sample photo \(index + 1)")
                    }
                }
            } header: {
                Text("Parallel downloads")
            } footer: {
                Text("Two async let bindings start both requests before the task awaits their results.")
            }
        }
        .navigationTitle("Concurrent tasks")
        .task(id: attempt) { await viewModel.runExample() }
    }
}

#Preview {
    NavigationStack { TasksInDepth() }
}

//
//  TasksInDepth.swift
//  ConcurrencyWithSwift
//
//  Created by Stefan Bayne on 11/22/22.
//

import SwiftUI

@MainActor
final class TasksViewModel: ObservableObject {
    @Published private(set) var images: [UIImage] = []
    @Published private(set) var errorMessage: String?

    func fetchImages() async {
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
}

struct TasksInDepth: View {
    @StateObject private var viewModel = TasksViewModel()

    var body: some View {
        VStack {
            if let error = viewModel.errorMessage {
                Text(error)
            } else if viewModel.images.isEmpty {
                ProgressView("Downloading images")
            } else {
                ForEach(viewModel.images.indices, id: \.self) { index in
                    Image(uiImage: viewModel.images[index])
                        .resizable()
                        .scaledToFit()
                        .frame(width: 200, height: 200)
                }
            }
        }
        .task {
            await logTaskPriorities()
            await viewModel.fetchImages()
        }
    }

    /// Logs observed priority because scheduling order can change between runs.
    private func logTaskPriorities() async {
        await withTaskGroup(of: Void.self) { group in
            group.addTask(priority: .low) {
                print("Low request: \(Task.currentPriority)")
            }
            group.addTask(priority: .high) {
                print("High request: \(Task.currentPriority)")
            }
        }
    }
}

struct TasksInDepth_Previews: PreviewProvider {
    static var previews: some View {
        TasksInDepth()
    }
}

//
//  DeepIntoAsyncAndAwait.swift
//  ConcurrencyWithSwift
//
//  Created by Stefan Bayne on 11/21/22.
//

import SwiftUI

/// Displays execution steps as they resume after each suspension point.
///
/// - Author: Stefan Bayne
/// - Since: 2022-11-21
struct DeepIntoAsyncAndAwait: View {
    @StateObject private var viewModel = AsyncAwaitViewModelDeepDive()
    @State private var attempt = 0

    var body: some View {
        List {
            Section {
                Text("The task pauses at each await. The steps appear as execution resumes.")
                ForEach(viewModel.steps, id: \.self) { step in
                    Label(step, systemImage: "checkmark.circle")
                }
            } header: {
                Text("Execution log")
            } footer: {
                if viewModel.isRunning {
                    ProgressView("Waiting for the next step")
                        .padding(.top, 8)
                }
            }
            Button("Run again", systemImage: "arrow.clockwise") { attempt += 1 }
                .disabled(viewModel.isRunning)
        }
        .navigationTitle("Async and await")
        .task(id: attempt) { await viewModel.runExample() }
    }
}

#Preview {
    NavigationStack { DeepIntoAsyncAndAwait() }
}

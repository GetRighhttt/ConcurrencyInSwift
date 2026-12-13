//
//  TaskOwnershipExample.swift
//  ConcurrencyInSwift
//
//  Created by Stefan Bayne on 12/13/26.
//

import SwiftUI

/// Runs a single cancellable task and a simulated receipt scan with a separate deadline.
@MainActor
final class TaskOwnershipViewModel: ObservableObject {
    @Published private(set) var simpleStatus = "Ready"
    @Published private(set) var scanStatus = "Ready"

    private var simpleTask: Task<Void, Never>?
    private let scanScope = ViewModelTaskScope()
    private var scanID: UUID?

    var isRunningSimple: Bool { simpleTask != nil }
    var isScanning: Bool { scanID != nil }

    /// A button action owns the task handle and cancels it when the screen disappears.
    func runSimple() {
        guard simpleTask == nil else { return }
        simpleStatus = "Running"
        simpleTask = Task { [weak self] in
            do {
                try await Task.sleep(for: .seconds(2))
                try Task.checkCancellation()
                self?.simpleStatus = "Finished"
                self?.simpleTask = nil
            } catch is CancellationError {
                // cancelSimple() has already cleared the handle and updated the status.
            } catch {
                self?.simpleStatus = error.localizedDescription
                self?.simpleTask = nil
            }
        }
    }

    func cancelSimple() {
        guard let simpleTask else { return }
        simpleTask.cancel()
        self.simpleTask = nil
        simpleStatus = "Cancelled"
    }

    /// Replaces the current scan and starts its deadline.
    /// - Parameter sample: Determines whether the simulated reader succeeds, fails, or runs past the deadline.
    func scan(_ sample: ScanSample) {
        scanScope.cancelAll()
        let id = UUID()
        scanID = id
        scanStatus = "Reading receipt"

        Task.scoped(
            to: scanScope,
            operation: { try await sample.read() },
            onSuccess: { [weak self] total in
                self?.finishScan(id, status: "Total found: \(total)")
            },
            onFailure: { [weak self] _ in
                self?.finishScan(id, status: "Couldn’t read the receipt")
            }
        )

        Task.scoped(to: scanScope) { [weak self] in
            do {
                try await Task.sleep(for: .seconds(4))
                try Task.checkCancellation()
                self?.finishScan(id, status: "Scan timed out")
            } catch {
                // Cancelling the scan also cancels its deadline.
            }
        }
    }

    func cancelScan() {
        guard let scanID else { return }
        finishScan(scanID, status: "Cancelled")
    }

    /// Releases both button-triggered operations at the screen boundary.
    func cancelAll() {
        cancelSimple()
        cancelScan()
    }

    private func finishScan(_ id: UUID, status: String) {
        guard scanID == id else { return }
        scanID = nil
        scanScope.cancelAll()
        scanStatus = status
    }

    enum ScanSample {
        case readable, unreadable, slow

        private enum ReadError: Error {
            case unreadable
        }

        /// Simulates a cancellable receipt reader without a camera or network connection.
        func read() async throws -> String {
            try await Task.sleep(for: .seconds(self == .slow ? 8 : 2))
            if self == .unreadable {
                throw ReadError.unreadable
            }
            return "$24.50"
        }
    }
}

/// Compares a plain Task handle with the scanner's ViewModel-owned task scope.
struct TaskOwnershipExample: View {
    @StateObject private var viewModel = TaskOwnershipViewModel()

    var body: some View {
        List {
            Section {
                LabeledContent("Status", value: viewModel.simpleStatus)
                Button("Run task") { viewModel.runSimple() }
                    .disabled(viewModel.isRunningSimple)
                Button("Cancel task") { viewModel.cancelSimple() }
                    .disabled(!viewModel.isRunningSimple)
            } header: {
                Text("Simple task")
            } footer: {
                Text("The view model stores one Task handle and uses it to cancel the work.")
            }

            Section {
                LabeledContent("Status", value: viewModel.scanStatus)
                Button(viewModel.isScanning ? "Replace scan" : "Scan receipt") {
                    viewModel.scan(.readable)
                }
                Button("Scan unreadable receipt") { viewModel.scan(.unreadable) }
                Button("Scan slow receipt") { viewModel.scan(.slow) }
                Button("Cancel scan") { viewModel.cancelScan() }
                    .disabled(!viewModel.isScanning)
            } header: {
                Text("Scoped receipt scan")
            } footer: {
                Text("The scope owns the simulated scan and its deadline. Starting another scan replaces both tasks.")
            }
        }
        .navigationTitle("Task ownership")
        .onDisappear { viewModel.cancelAll() }
    }
}

#Preview {
    NavigationStack { TaskOwnershipExample() }
}

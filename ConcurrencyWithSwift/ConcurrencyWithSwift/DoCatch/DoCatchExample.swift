//
//  DoCatchExample.swift
//  ConcurrencyWithSwift
//
//  Created by Stefan Bayne on 11/21/22.
//

import SwiftUI

/// Shows how try? and try handle results from the same sample data source.
///
/// - Author: Stefan Bayne
/// - Since: 2022-11-21
struct DoCatchExample: View {
    @StateObject private var viewModel = DoCatchViewModel()

    var body: some View {
        List {
            Section("Result") {
                if let output = viewModel.output {
                    Text(output)
                        .font(.body.monospaced())
                        .textSelection(.enabled)
                } else {
                    Text("Run the example to see how each call handles the result.")
                        .foregroundStyle(.secondary)
                }
            }
            Button("Run example", systemImage: "play") { viewModel.fetchTitle() }
        }
        .navigationTitle("Error handling")
    }
}

#Preview {
    NavigationStack { DoCatchExample() }
}

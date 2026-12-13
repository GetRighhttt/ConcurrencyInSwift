//
//  ContentView.swift
//  ConcurrencyInSwift
//
//  Created by Stefan Bayne on 11/21/22.
//

import SwiftUI

/// Links to the concurrency lessons so each example can run on its own screen.
///
/// - Author: Stefan Bayne
/// - Since: 2022-11-21
struct ContentView: View {
    var body: some View {
        NavigationStack {
            List {
                Section("Examples") {
                    NavigationLink {
                        DeepIntoAsyncAndAwait()
                    } label: {
                        lesson("Async and await", "Follow three steps across two suspension points.", symbol: "clock")
                    }
                    NavigationLink {
                        TasksInDepth()
                    } label: {
                        lesson("Concurrent tasks", "Inspect task priorities and download two photos in parallel.", symbol: "arrow.triangle.branch")
                    }
                    NavigationLink {
                        TaskOwnershipExample()
                    } label: {
                        lesson("Task ownership", "Compare a single task with a scoped receipt scan.", symbol: "checklist")
                    }
                    NavigationLink {
                        DoCatchExample()
                    } label: {
                        lesson("Error handling", "Compare try and try? against a sample data source.", symbol: "exclamationmark.arrow.circlepath")
                    }
                    NavigationLink {
                        DownloadImagesExample()
                    } label: {
                        lesson("Async image loading", "Follow a network request from loading to its result.", symbol: "photo")
                    }
                }
            }
            .listStyle(.insetGrouped)
            .navigationTitle("Swift Concurrency")
        }
        .tint(Color("AccentColor"))
    }

    private func lesson(_ title: String, _ detail: String, symbol: String) -> some View {
        HStack(alignment: .top, spacing: 14) {
            Image(systemName: symbol)
                .font(.body.weight(.semibold))
                .foregroundStyle(Color.accentColor)
                .frame(width: 42, height: 42)
                .background(Color.accentColor.opacity(0.12), in: RoundedRectangle(cornerRadius: 12))
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.headline)
                Text(detail)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(.vertical, 8)
        .accessibilityElement(children: .combine)
    }
}

#Preview {
    ContentView()
}

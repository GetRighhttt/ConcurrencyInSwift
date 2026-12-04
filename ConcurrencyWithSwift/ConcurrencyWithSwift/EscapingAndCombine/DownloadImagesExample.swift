//
//  DownloadImagesExample.swift
//  ConcurrencyWithSwift
//
//  Created by Stefan Bayne on 11/21/22.
//

import SwiftUI

/// Uses the async download to demonstrate progress, success, and retry.
///
/// - Author: Stefan Bayne
/// - Since: 2022-11-21
struct DownloadImagesExample: View {
    @StateObject private var viewModel = DownloadViewModel()
    @State private var attempt = 0

    var body: some View {
        List {
            Section("Response") {
                if let image = viewModel.image {
                    Image(uiImage: image)
                        .resizable()
                        .scaledToFit()
                        .accessibilityLabel("Downloaded sample photo")
                } else if let error = viewModel.errorMessage {
                    Text(error).foregroundStyle(.secondary)
                    Button("Try again") { attempt += 1 }
                } else {
                    ProgressView("Downloading image")
                }
            }
        }
        .navigationTitle("Async image loading")
        .task(id: attempt) { await viewModel.fetchImage() }
    }
}

#Preview {
    NavigationStack { DownloadImagesExample() }
}

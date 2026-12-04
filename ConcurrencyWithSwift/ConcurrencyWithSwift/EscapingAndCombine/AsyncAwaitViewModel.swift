//
//  ViewModel.swift
//  ConcurrencyWithSwift
//
//  Created by Stefan Bayne on 11/21/22.
//

import Combine
import UIKit

/// Publishes a downloaded photo or a request error and drops results after cancellation.
///
/// - Author: Stefan Bayne
/// - Since: 2022-11-21
@MainActor
final class DownloadViewModel: ObservableObject {
    @Published private(set) var image: UIImage?
    @Published private(set) var errorMessage: String?

    private let loader = DataManager()

    func fetchImage() async {
        errorMessage = nil
        do {
            let loadedImage = try await loader.downloadWithAsyncAwait()
            try Task.checkCancellation()
            image = loadedImage
        } catch {
            if !Task.isCancelled {
                errorMessage = error.localizedDescription
            }
        }
    }
}

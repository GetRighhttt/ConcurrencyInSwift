//
//  ViewModel.swift
//  ConcurrencyWithSwift
//
//  Created by Stefan Bayne on 11/21/22.
//

import Combine
import UIKit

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

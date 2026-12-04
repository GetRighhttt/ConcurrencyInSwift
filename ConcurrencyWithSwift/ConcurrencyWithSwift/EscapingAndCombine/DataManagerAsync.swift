//
//  DataManagerAsync.swift
//  ConcurrencyWithSwift
//
//  Created by Stefan Bayne on 11/21/22.
//

import Combine
import UIKit

/// Uses the same image response validation for callback, Combine, and async downloads.
///
/// - Author: Stefan Bayne
/// - Since: 2022-11-21
struct DataManager {
    private let url: URL

    init(photoID: Int = 10) {
        url = URL(string: "https://picsum.photos/id/\(photoID)/200")!
    }

    /// Delivers the result on the URLSession callback queue.
    func downloadWithEscaping(completion: @escaping (Result<UIImage, Error>) -> Void) {
        URLSession.shared.dataTask(with: url) { data, response, error in
            if let error {
                completion(.failure(error))
                return
            }
            completion(Result { try decodeImage(data: data, response: response) })
        }.resume()
    }

    func downloadWithCombine() -> AnyPublisher<UIImage, Error> {
        URLSession.shared.dataTaskPublisher(for: url)
            .tryMap { try decodeImage(data: $0.data, response: $0.response) }
            .eraseToAnyPublisher()
    }

    func downloadWithAsyncAwait() async throws -> UIImage {
        let (data, response) = try await URLSession.shared.data(from: url)
        return try decodeImage(data: data, response: response)
    }

    private func decodeImage(data: Data?, response: URLResponse?) throws -> UIImage {
        guard let response = response as? HTTPURLResponse,
              (200..<300).contains(response.statusCode) else {
            throw URLError(.badServerResponse)
        }
        guard let data, let image = UIImage(data: data) else {
            throw URLError(.cannotDecodeContentData)
        }
        return image
    }
}

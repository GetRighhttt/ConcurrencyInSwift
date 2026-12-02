//
//  DownloadImagesExample.swift
//  ConcurrencyWithSwift
//
//  Created by Stefan Bayne on 11/21/22.
//

import SwiftUI

struct DownloadImagesExample: View {
    @StateObject private var viewModel = DownloadViewModel()

    var body: some View {
        Group {
            if let image = viewModel.image {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 200, height: 200)
            } else if let error = viewModel.errorMessage {
                Text(error)
            } else {
                ProgressView("Downloading image")
            }
        }
        .task { await viewModel.fetchImage() }
    }
}

struct DownloadImagesExample_Previews: PreviewProvider {
    static var previews: some View {
        DownloadImagesExample()
    }
}

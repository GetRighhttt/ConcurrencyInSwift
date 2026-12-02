//
//  DeepIntoAsyncAndAwait.swift
//  ConcurrencyWithSwift
//
//  Created by Stefan Bayne on 11/21/22.
//

import SwiftUI

struct DeepIntoAsyncAndAwait: View {
    @StateObject private var viewModel = AsyncAwaitViewModelDeepDive()

    var body: some View {
        List(viewModel.steps, id: \.self) { step in
            Text(step)
        }
        .listStyle(.plain)
        .navigationTitle("Async and await")
        .task { try? await viewModel.runExample() }
    }
}

struct DeepIntoAsyncAndAwait_Previews: PreviewProvider {
    static var previews: some View {
        DeepIntoAsyncAndAwait()
    }
}

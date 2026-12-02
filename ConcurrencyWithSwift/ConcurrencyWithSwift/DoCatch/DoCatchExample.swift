//
//  DoCatchExample.swift
//  ConcurrencyWithSwift
//
//  Created by Stefan Bayne on 11/21/22.
//

import SwiftUI

struct DoCatchExample: View {
    @StateObject private var viewModel = DoCatchViewModel()

    var body: some View {
        Text(viewModel.text)
            .multilineTextAlignment(.center)
            .frame(width: 200, height: 200)
            .background(Color.yellow)
            .onTapGesture { viewModel.fetchTitle() }
    }
}

struct DoCatchExample_Previews: PreviewProvider {
    static var previews: some View {
        DoCatchExample()
    }
}

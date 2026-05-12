//
//  smarthomeApp.swift
//  smarthome
//
//  Created by tuncay on 12.05.2026.
//

import SwiftUI

@main
struct smarthomeApp: App {
    @State private var viewModel = HomeViewModel()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(viewModel)
        }
    }
}

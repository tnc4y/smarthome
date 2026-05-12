//
//  ContentView.swift
//  smarthome
//
//  Created by tuncay on 12.05.2026.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            Tab("Dashboard", systemImage: "house.fill") {
                DashboardView()
            }
            Tab("Odalar", systemImage: "door.left.hand.open") {
                RoomsView()
            }
            Tab("Otomasyonlar", systemImage: "bolt.fill") {
                AutomationsView()
            }
        }
    }
}

#Preview {
    ContentView()
        .environment(HomeViewModel())
}

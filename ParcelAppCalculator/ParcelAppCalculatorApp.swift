//
//  ParcelAppCalculatorApp.swift
//  ParcelAppCalculator
//
//  Created by Shamila Ashan Gunarathna on 2025-10-22.
//

import SwiftUI
import SwiftData

@main
struct ParcelAppCalculatorApp: App {
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            Item.self,
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)

        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(sharedModelContainer)
    }
}

//
//  iLedgeApp.swift
//  iLedge
//
//  Created by Wentao Wang on 2025-11-21.
//

import SwiftUI
import SwiftData

@main
struct iLedgeApp: App {
    @StateObject private var themeManager = ThemeManager()
    @StateObject private var localizationManager = LocalizationManager()
    
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            Account.self,
            Expense.self,
            Item.self, // Keep for backward compatibility, can be removed later
        ])
        
        // Configure for local storage
        // For future iCloud sync, change to:
        // ModelConfiguration(schema: schema, cloudKitDatabase: .automatic)
        let modelConfiguration = ModelConfiguration(
            schema: schema,
            isStoredInMemoryOnly: false,
            allowsSave: true
        )

        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    var body: some Scene {
        WindowGroup {
            MainTabView()
                .environmentObject(themeManager)
                .environmentObject(localizationManager)
                .preferredColorScheme(themeManager.colorScheme)
                .environment(\.locale, localizationManager.locale)
        }
        .modelContainer(sharedModelContainer)
    }
}

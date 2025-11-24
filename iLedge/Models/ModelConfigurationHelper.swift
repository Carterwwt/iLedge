//
//  ModelConfigurationHelper.swift
//  iLedge
//
//  Created by Wentao Wang on 2025-11-21.
//

import Foundation
import SwiftData

/// Helper class to manage ModelContainer configuration
/// Provides flexibility to switch between local and iCloud storage
enum StorageMode {
    case local
    case iCloud
}

struct ModelConfigurationHelper {
    static func createModelContainer(mode: StorageMode = .local) -> ModelContainer {
        let schema = Schema([
            Account.self,
            Expense.self,
            Item.self, // Keep for backward compatibility
        ])
        
        let modelConfiguration: ModelConfiguration
        
        switch mode {
        case .local:
            // Local storage - data stored on device only
            modelConfiguration = ModelConfiguration(
                schema: schema,
                isStoredInMemoryOnly: false,
                allowsSave: true
            )
            
        case .iCloud:
            // iCloud storage - data synced across devices
            // Note: Requires iCloud capability enabled in Xcode project settings
            // Also requires CloudKit container identifier in entitlements
            // SwiftData automatically uses CloudKit when iCloud capability is enabled
            // Use standard configuration - CloudKit integration is automatic via entitlements
            modelConfiguration = ModelConfiguration(
                schema: schema,
                isStoredInMemoryOnly: false,
                allowsSave: true
            )
        }
        
        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }
    
    /// Migrate from local to iCloud storage
    /// This should be called when user enables iCloud sync in settings
    static func migrateToiCloud() throws {
        // Implementation for migration would go here
        // This is a placeholder for future implementation
        // Would involve:
        // 1. Exporting local data
        // 2. Creating new iCloud ModelContainer
        // 3. Importing data to iCloud container
        // 4. Removing local container
        throw NSError(domain: "ModelConfigurationHelper", code: 1, userInfo: [NSLocalizedDescriptionKey: "Migration not yet implemented"])
    }
}


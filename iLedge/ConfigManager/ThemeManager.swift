//
//  ThemeManager.swift
//  iLedge
//
//  Created by Wentao Wang on 2025-11-21.
//

import SwiftUI
import Combine

enum AppTheme: String, CaseIterable {
    case light = "light"
    case dark = "dark"
    case system = "system"
    
    var displayName: String {
        switch self {
        case .light:
            return NSLocalizedString("theme.light", comment: "")
        case .dark:
            return NSLocalizedString("theme.dark", comment: "")
        case .system:
            return NSLocalizedString("theme.system", comment: "")
        }
    }
    
    var localizedDisplayName: String {
        displayName
    }
    
    var colorScheme: ColorScheme? {
        switch self {
        case .light:
            return .light
        case .dark:
            return .dark
        case .system:
            return nil
        }
    }
}

class ThemeManager: ObservableObject {
    @Published private(set) var currentTheme: AppTheme {
        didSet {
            UserDefaults.standard.set(currentTheme.rawValue, forKey: "appTheme")
        }
    }
    
    init() {
        let savedTheme = UserDefaults.standard.string(forKey: "appTheme") ?? AppTheme.system.rawValue
        self.currentTheme = AppTheme(rawValue: savedTheme) ?? .system
    }
    
    func setTheme(_ theme: AppTheme) {
        currentTheme = theme
    }
    
    var colorScheme: ColorScheme? {
        currentTheme.colorScheme
    }
}


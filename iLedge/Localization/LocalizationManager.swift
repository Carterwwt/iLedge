//
//  LocalizationManager.swift
//  iLedge
//
//  Created by Wentao Wang on 2025-11-21.
//

import Foundation
import SwiftUI
import Combine

enum AppLanguage: String, CaseIterable, Identifiable {
    case english = "en"
    case chineseSimplified = "zh-Hans"
    case chineseTraditional = "zh-Hant"
    case japanese = "ja"
    case korean = "ko"
    case spanish = "es"
    case french = "fr"
    case german = "de"
    
    var id: String { rawValue }
    
    var displayName: String {
        switch self {
        case .english:
            return "English"
        case .chineseSimplified:
            return "简体中文"
        case .chineseTraditional:
            return "繁體中文"
        case .japanese:
            return "日本語"
        case .korean:
            return "한국어"
        case .spanish:
            return "Español"
        case .french:
            return "Français"
        case .german:
            return "Deutsch"
        }
    }
    
    var locale: Locale {
        Locale(identifier: rawValue)
    }
}

class LocalizationManager: ObservableObject {
    @AppStorage("appLanguage") private var languageCode: String = AppLanguage.english.rawValue
    
    var currentLanguage: AppLanguage {
        get {
            AppLanguage(rawValue: languageCode) ?? .english
        }
        set {
            languageCode = newValue.rawValue
            objectWillChange.send()
        }
    }
    
    var locale: Locale {
        currentLanguage.locale
    }
    
    // Bundle for localized strings
    var bundle: Bundle {
        guard let path = Bundle.main.path(forResource: currentLanguage.rawValue, ofType: "lproj"),
              let bundle = Bundle(path: path) else {
            return Bundle.main
        }
        return bundle
    }
}

// MARK: - String Extension for Localization

extension String {
    /// Localized string using the current app language
    /// Works with xcstrings format - uses NSLocalizedString which respects the environment locale
    var localized: String {
        return NSLocalizedString(self, comment: "")
    }
    
    /// Localized string with arguments
    func localized(_ arguments: CVarArg...) -> String {
        return String(format: NSLocalizedString(self, comment: ""), arguments: arguments)
    }
}


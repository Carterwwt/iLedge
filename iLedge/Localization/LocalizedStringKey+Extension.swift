//
//  LocalizedStringKey+Extension.swift
//  iLedge
//
//  Created by Wentao Wang on 2025-11-21.
//

import SwiftUI

// MARK: - Convenience Helper

struct LocalizedText {
    static func string(_ key: String) -> String {
        return NSLocalizedString(key, comment: "")
    }
}


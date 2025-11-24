//
//  ActionButtonsView.swift
//  iLedge
//
//  Created by Wentao Wang on 2025-11-24.
//


import SwiftUI

struct ActionButtonsView: View {
    @Environment(\.colorScheme) var colorScheme
    
    var buttonBackground: Color {
        AppConfig.Colors.buttonBackground(for: colorScheme)
    }
    
    var buttonTextColor: Color {
        AppConfig.Colors.primaryText(for: colorScheme)
    }
    
    var body: some View {
        HStack(spacing: 12) {
            // Send button (light green background)
            ActionButton(
                title: "home.send",
                backgroundColor: AppConfig.Colors.accent,
                textColor: AppConfig.Colors.black
            )
            
            // Add money button
            ActionButton(
                title: "home.add.money",
                backgroundColor: buttonBackground,
                textColor: buttonTextColor
            )
            
            // Request button
            ActionButton(
                title: "home.request",
                backgroundColor: buttonBackground,
                textColor: buttonTextColor
            )
        }
    }
}

struct ActionButton: View {
    let title: String
    let backgroundColor: Color
    let textColor: Color
    
    var body: some View {
        Button(action: {}) {
            Text(NSLocalizedString(title, comment: ""))
                .font(AppConfig.Fonts.system(size: AppConfig.Fonts.body, weight: AppConfig.Fonts.semibold))
                .foregroundColor(textColor)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 12)
                .background {
                    Capsule()
                        .fill(backgroundColor)
                }
        }
    }
}


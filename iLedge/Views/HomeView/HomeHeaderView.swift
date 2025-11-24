//
//  HomeHeaderView.swift
//  iLedge
//
//  Created by Wentao Wang on 2025-11-24.
//


import SwiftUI

struct HomeHeaderView: View {
    @Environment(\.colorScheme) var colorScheme
    @Environment(\.dismiss) var dismiss
    
    var profileBackground: Color {
        AppConfig.Colors.profileBackground(for: colorScheme)
    }
    
    var iconButtonBackground: Color {
        AppConfig.Colors.buttonBackground(for: colorScheme)
    }
    
    var textColor: Color {
        AppConfig.Colors.primaryText(for: colorScheme)
    }
    
    var body: some View {
        HStack {
            // Profile Icon
            NavigationLink(value: NavigationDestination.settings) {
                Circle()
                    .fill(profileBackground)
                    .frame(width: 40, height: 40)
                    .overlay {
                        Text("WW")
                            .font(AppConfig.Fonts.system(size: AppConfig.Fonts.body, weight: AppConfig.Fonts.semibold))
                            .foregroundColor(textColor)
                    }
            }
            .buttonStyle(.plain)
            
            Spacer()
            
            // Action Button (like "Earn HK$500")
            Button(action: {}) {
                Text("home.add.transaction")
                    .font(AppConfig.Fonts.system(size: AppConfig.Fonts.body, weight: AppConfig.Fonts.semibold))
                    .foregroundColor(AppConfig.Colors.black)
                    .padding(.horizontal, AppConfig.Spacing.large)
                    .padding(.vertical, AppConfig.Spacing.small)
                    .background {
                        Capsule()
                            .fill(AppConfig.Colors.accent)
                    }
            }
            
            // Icon button
            Button(action: {}) {
                Image(systemName: "leaf.fill")
                    .font(AppConfig.Fonts.system(size: AppConfig.Fonts.large))
                    .foregroundColor(AppConfig.Colors.accent)
                    .frame(width: 32, height: 32)
                    .background {
                        Circle()
                            .fill(iconButtonBackground)
                    }
            }
            .padding(.leading, 8)
        }
    }
}

#Preview {
    HomeHeaderView()
        .environmentObject(ThemeManager())
        .environmentObject(LocalizationManager())
}

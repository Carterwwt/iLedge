//
//  TransactionsSectionView.swift
//  iLedge
//
//  Created by Wentao Wang on 2025-11-24.
//


import SwiftUI

struct TransactionsSectionView: View {
    @Environment(\.colorScheme) var colorScheme
    
    var primaryTextColor: Color {
        AppConfig.Colors.primaryText(for: colorScheme)
    }
    
    var secondaryTextColor: Color {
        AppConfig.Colors.secondaryText(for: colorScheme)
    }
    
    var iconBackground: Color {
        AppConfig.Colors.buttonBackground(for: colorScheme)
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: AppConfig.Spacing.medium) {
            HStack {
                Text("home.transactions")
                    .font(AppConfig.Fonts.system(size: AppConfig.Fonts.title, weight: AppConfig.Fonts.semibold))
                    .foregroundColor(primaryTextColor)
                
                Spacer()
                
                Button("home.transactions.see.all") {
                    // Navigate to transactions
                }
                .font(AppConfig.Fonts.system(size: AppConfig.Fonts.body, weight: AppConfig.Fonts.medium))
                .foregroundColor(AppConfig.Colors.accent)
            }
            .padding(.horizontal, AppConfig.Spacing.xs)
            
            // Transaction Item
            HStack(spacing: AppConfig.Spacing.medium) {
                // Icon
                Circle()
                    .fill(iconBackground)
                    .frame(width: 40, height: 40)
                    .overlay {
                        Image(systemName: "arrow.down")
                            .font(AppConfig.Fonts.system(size: AppConfig.Fonts.large, weight: AppConfig.Fonts.semibold))
                            .foregroundColor(AppConfig.Colors.accent)
                    }
                
                VStack(alignment: .leading, spacing: AppConfig.Spacing.xs) {
                    Text("WANG WENTAO")
                        .font(AppConfig.Fonts.system(size: AppConfig.Fonts.bodyMedium, weight: AppConfig.Fonts.medium))
                        .foregroundColor(primaryTextColor)
                    Text("home.transactions.today")
                        .font(AppConfig.Fonts.system(size: AppConfig.Fonts.body - 1))
                        .foregroundColor(secondaryTextColor)
                }
                
                Spacer()
                
                Text("+ 0.00 USD")
                    .font(AppConfig.Fonts.system(size: AppConfig.Fonts.bodyMedium, weight: AppConfig.Fonts.semibold))
                    .foregroundColor(AppConfig.Colors.accent)
            }
            .padding(.vertical, AppConfig.Spacing.small)
        }
    }
}
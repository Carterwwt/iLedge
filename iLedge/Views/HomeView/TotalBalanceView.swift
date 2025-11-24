//
//  TotalBalanceView.swift
//  iLedge
//
//  Created by Wentao Wang on 2025-11-24.
//


import SwiftUI

struct TotalBalanceView: View {
    @Environment(\.colorScheme) var colorScheme
    
    var primaryTextColor: Color {
        AppConfig.Colors.primaryText(for: colorScheme)
    }
    
    var secondaryTextColor: Color {
        AppConfig.Colors.secondaryText(for: colorScheme)
    }
    
    var tertiaryTextColor: Color {
        AppConfig.Colors.tertiaryText(for: colorScheme)
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("home.total.balance")
                .font(AppConfig.Fonts.system(size: AppConfig.Fonts.body))
                .foregroundColor(secondaryTextColor)
            
            HStack(alignment: .firstTextBaseline, spacing: AppConfig.Spacing.medium) {
                Text("0.00")
                    .font(AppConfig.Fonts.system(size: AppConfig.Fonts.display, weight: AppConfig.Fonts.bold))
                    .foregroundColor(primaryTextColor)
                
                Text("CNY")
                    .font(AppConfig.Fonts.system(size: AppConfig.Fonts.title2, weight: AppConfig.Fonts.medium))
                    .foregroundColor(tertiaryTextColor)
                
                Spacer()
                
                // Chart icon
                Button(action: {}) {
                    Image(systemName: "chart.bar.fill")
                        .font(AppConfig.Fonts.system(size: AppConfig.Fonts.large))
                        .foregroundColor(AppConfig.Colors.accent)
                }
            }
        }
    }
}

#Preview {
    TotalBalanceView()
        .environment(\.colorScheme, .light)
}
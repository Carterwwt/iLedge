//
//  ReportsView.swift
//  iLedge
//
//  Created by Wentao Wang on 2025-11-21.
//

import SwiftUI

struct ReportsView: View {
    @Environment(\.colorScheme) var colorScheme
    @EnvironmentObject var localizationManager: LocalizationManager
    @EnvironmentObject var themeManager: ThemeManager
    
    var backgroundColor: Color {
        AppConfig.Colors.background(for: colorScheme)
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
                backgroundColor
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 24) {
                        // Summary Cards
                        HStack(spacing: 16) {
                            SummaryCardView(
                                title: "reports.this.month",
                                amount: "$0.00",
                                change: "+0%",
                                color: AppConfig.Colors.accent
                            )
                            
                            SummaryCardView(
                                title: "reports.last.month",
                                amount: "$0.00",
                                change: "+0%",
                                color: AppConfig.Colors.accent
                            )
                        }
                        .padding(.horizontal)
                        
                        // Chart Placeholder
                        ChartPlaceholderView()
                            .padding(.horizontal)
                        
                        // Category Breakdown
                        CategoryBreakdownView()
                            .padding(.horizontal)
                    }
                    .padding(.top)
                    .padding(.bottom, 100) // Space for tab bar
                }
            }
            .navigationTitle("reports.title")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    ProfileIconButton()
                }
            }
            .navigationDestination(for: NavigationDestination.self) { destination in
                switch destination {
                case .settings:
                    SettingsView()
                        .environmentObject(themeManager)
                        .environmentObject(localizationManager)
                }
            }
        }
    }
}

struct SummaryCardView: View {
    let title: String
    let amount: String
    let change: String
    let color: Color
    @Environment(\.colorScheme) var colorScheme
    
    var cardBackground: Color {
        AppConfig.Colors.cardBackground(for: colorScheme)
    }
    
    var primaryTextColor: Color {
        AppConfig.Colors.primaryText(for: colorScheme)
    }
    
    var secondaryTextColor: Color {
        AppConfig.Colors.secondaryText(for: colorScheme)
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(NSLocalizedString(title, comment: ""))
                .font(AppConfig.Fonts.system(size: AppConfig.Fonts.body))
                .foregroundColor(secondaryTextColor)
            
            Text(amount)
                .font(AppConfig.Fonts.system(size: AppConfig.Fonts.title2, weight: AppConfig.Fonts.bold))
                .foregroundColor(primaryTextColor)
            
            HStack(spacing: AppConfig.Spacing.xs) {
                Image(systemName: "arrow.up.right")
                    .font(AppConfig.Fonts.system(size: AppConfig.Fonts.caption - 2))
                Text(change)
                    .font(AppConfig.Fonts.system(size: AppConfig.Fonts.caption))
            }
            .foregroundColor(color)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background {
            RoundedRectangle(cornerRadius: AppConfig.CornerRadius.large)
                .fill(cardBackground)
        }
    }
}

struct ChartPlaceholderView: View {
    @Environment(\.colorScheme) var colorScheme
    
    var cardBackground: Color {
        AppConfig.Colors.cardBackground(for: colorScheme)
    }
    
    var primaryTextColor: Color {
        AppConfig.Colors.primaryText(for: colorScheme)
    }
    
    var secondaryTextColor: Color {
        AppConfig.Colors.secondaryText(for: colorScheme)
    }
    
    var iconColor: Color {
        AppConfig.Colors.icon(for: colorScheme)
    }
    
    var body: some View {
        VStack(spacing: AppConfig.Spacing.large) {
            Text("reports.spending.overview")
                .font(AppConfig.Fonts.system(size: AppConfig.Fonts.body, weight: AppConfig.Fonts.semibold))
                .foregroundColor(primaryTextColor)
                .frame(maxWidth: .infinity, alignment: .leading)
            
            RoundedRectangle(cornerRadius: AppConfig.CornerRadius.large)
                .fill(cardBackground)
                .frame(height: 250)
                .overlay {
                    VStack {
                        Image(systemName: "chart.bar.fill")
                            .font(AppConfig.Fonts.system(size: AppConfig.Fonts.iconXXLarge))
                            .foregroundColor(iconColor)
                        Text("reports.chart.placeholder")
                            .font(AppConfig.Fonts.system(size: AppConfig.Fonts.body))
                            .foregroundColor(secondaryTextColor)
                            .padding(.top, AppConfig.Spacing.small)
                    }
                }
        }
    }
}

struct CategoryBreakdownView: View {
    @Environment(\.colorScheme) var colorScheme
    
    var cardBackground: Color {
        AppConfig.Colors.cardBackground(for: colorScheme)
    }
    
    var primaryTextColor: Color {
        AppConfig.Colors.primaryText(for: colorScheme)
    }
    
    var secondaryTextColor: Color {
        AppConfig.Colors.secondaryText(for: colorScheme)
    }
    
    var iconColor: Color {
        AppConfig.Colors.icon(for: colorScheme)
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: AppConfig.Spacing.large) {
            Text("reports.category.breakdown")
                .font(AppConfig.Fonts.system(size: AppConfig.Fonts.body, weight: AppConfig.Fonts.semibold))
                .foregroundColor(primaryTextColor)
            
            RoundedRectangle(cornerRadius: AppConfig.CornerRadius.large)
                .fill(cardBackground)
                .frame(height: 200)
                .overlay {
                    VStack {
                        Image(systemName: "chart.pie.fill")
                            .font(AppConfig.Fonts.system(size: AppConfig.Fonts.iconXLarge))
                            .foregroundColor(iconColor)
                        Text("reports.no.data")
                            .font(AppConfig.Fonts.system(size: AppConfig.Fonts.body))
                            .foregroundColor(secondaryTextColor)
                            .padding(.top, AppConfig.Spacing.small)
                    }
                }
        }
    }
}

#Preview {
    ReportsView()
        .environmentObject(ThemeManager())
        .environmentObject(LocalizationManager())
}


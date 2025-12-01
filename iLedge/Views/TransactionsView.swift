//
//  TransactionsView.swift
//  iLedge
//
//  Created by Wentao Wang on 2025-11-21.
//

import SwiftUI

struct TransactionsView: View {
    @Environment(\.colorScheme) var colorScheme
    @EnvironmentObject var localizationManager: LocalizationManager
    @EnvironmentObject var themeManager: ThemeManager
    
    var backgroundColor: Color {
        AppConfig.Colors.background(for: colorScheme)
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
        NavigationStack {
            ZStack {
                backgroundColor
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 0) {
                        // Empty state
                        VStack(spacing: 16) {
                            Image(systemName: "list.bullet.rectangle")
                                .font(AppConfig.Fonts.system(size: AppConfig.Fonts.iconHuge))
                                .foregroundColor(iconColor)
                            
                            Text("transactions.empty.title")
                                .font(AppConfig.Fonts.system(size: AppConfig.Fonts.title2, weight: AppConfig.Fonts.semibold))
                                .foregroundColor(primaryTextColor)
                            
                            Text("transactions.empty.description")
                                .font(AppConfig.Fonts.system(size: AppConfig.Fonts.body))
                                .foregroundColor(secondaryTextColor)
                                .multilineTextAlignment(.center)
                            
                            Button(action: {}) {
                                Label("transactions.add.asset", systemImage: "plus.circle.fill")
                                    .font(AppConfig.Fonts.system(size: AppConfig.Fonts.body, weight: AppConfig.Fonts.semibold))
                                    .foregroundColor(AppConfig.Colors.black)
                                    .padding(.horizontal, AppConfig.Spacing.xxl)
                                    .padding(.vertical, AppConfig.Spacing.medium)
                                    .background {
                                        RoundedRectangle(cornerRadius: AppConfig.CornerRadius.medium)
                                            .fill(AppConfig.Colors.accent)
                                    }
                            }
                            .padding(.top, 8)
                        }
                        .padding(.top, 100)
                        .padding(.horizontal)
                    }
                    .padding(.bottom, 100) // Space for tab bar
                }
            }
            .navigationTitle("transactions.title")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    HStack(spacing: 12) {
                        Button(action: {}) {
                            Image(systemName: "plus.circle.fill")
                                .font(AppConfig.Fonts.system(size: AppConfig.Fonts.title3))
                                .foregroundColor(AppConfig.Colors.accent)
                        }
                        
                        ProfileIconButton()
                    }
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

#Preview {
    TransactionsView()
        .environmentObject(ThemeManager())
        .environmentObject(LocalizationManager())
}


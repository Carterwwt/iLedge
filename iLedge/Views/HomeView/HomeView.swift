//
//  HomeView.swift
//  iLedge
//
//  Created by Wentao Wang on 2025-11-21.
//

import SwiftUI

struct HomeView: View {
    @Binding var selectedTab: Int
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
                    VStack(spacing: 0) {
                        // Top Header Section
                        HomeHeaderView()
                            .padding(.horizontal)
                            .padding(.top, 8)
                        
                        // Total Balance Section
                        TotalBalanceView()
                            .padding(.horizontal)
                            .padding(.top, 24)
                        
                        // Action Buttons (Send, Add money, Request)
                        ActionButtonsView()
                            .padding(.horizontal)
                            .padding(.top, 20)
                        
                        // Main Account Card
                        MainAccountCardView()
                            .padding(.horizontal)
                            .padding(.top, 24)
                        
                        // Tasks Section
                        TasksSectionView()
                            .padding(.horizontal)
                            .padding(.top, 24)
                        
                        // Transactions Section
                        TransactionsSectionView()
                            .padding(.horizontal)
                            .padding(.top, 24)
                    }
                    .padding(.bottom, 100) // Space for tab bar
                }
            }
            .navigationBarHidden(true)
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

enum NavigationDestination: Hashable {
    case settings
}

#Preview {
    HomeView(selectedTab: .constant(0))
        .environmentObject(ThemeManager())
        .preferredColorScheme(.dark)
        .environmentObject(LocalizationManager())
}

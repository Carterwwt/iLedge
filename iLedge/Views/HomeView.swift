//
//  HomeView.swift
//  iLedge
//
//  Created by Wentao Wang on 2025-11-21.
//

import SwiftUI

struct HomeView: View {
    @Environment(\.colorScheme) var colorScheme
    
    var backgroundColor: Color {
        colorScheme == .dark ? Color(red: 0.05, green: 0.05, blue: 0.05) : Color(red: 0.95, green: 0.95, blue: 0.95)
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
        }
    }
}

struct HomeHeaderView: View {
    @Environment(\.colorScheme) var colorScheme
    
    var profileBackground: Color {
        colorScheme == .dark ? Color(red: 0.2, green: 0.2, blue: 0.2) : Color(red: 0.85, green: 0.85, blue: 0.85)
    }
    
    var iconButtonBackground: Color {
        colorScheme == .dark ? Color(red: 0.15, green: 0.15, blue: 0.15) : Color(red: 0.9, green: 0.9, blue: 0.9)
    }
    
    var textColor: Color {
        colorScheme == .dark ? .white : .black
    }
    
    var body: some View {
        HStack {
            // Profile Icon
            Circle()
                .fill(profileBackground)
                .frame(width: 40, height: 40)
                .overlay {
                    Text("WW")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(textColor)
                }
            
            Spacer()
            
            // Action Button (like "Earn HK$500")
            Button(action: {}) {
                Text("Add Transaction")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(.black)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                    .background {
                        Capsule()
                            .fill(Color(red: 0.4, green: 0.9, blue: 0.5)) // Light green
                    }
            }
            
            // Icon button
            Button(action: {}) {
                Image(systemName: "leaf.fill")
                    .font(.system(size: 16))
                    .foregroundColor(Color(red: 0.4, green: 0.9, blue: 0.5))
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

struct TotalBalanceView: View {
    @Environment(\.colorScheme) var colorScheme
    
    var primaryTextColor: Color {
        colorScheme == .dark ? .white : .black
    }
    
    var secondaryTextColor: Color {
        colorScheme == .dark ? Color(white: 0.6) : Color(white: 0.4)
    }
    
    var tertiaryTextColor: Color {
        colorScheme == .dark ? Color(white: 0.7) : Color(white: 0.3)
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Total balance")
                .font(.system(size: 14))
                .foregroundColor(secondaryTextColor)
            
            HStack(alignment: .firstTextBaseline, spacing: 12) {
                Text("0.00")
                    .font(.system(size: 42, weight: .bold, design: .default))
                    .foregroundColor(primaryTextColor)
                
                Text("CNY")
                    .font(.system(size: 20, weight: .medium))
                    .foregroundColor(tertiaryTextColor)
                
                Spacer()
                
                // Chart icon
                Button(action: {}) {
                    Image(systemName: "chart.bar.fill")
                        .font(.system(size: 16))
                        .foregroundColor(Color(red: 0.4, green: 0.9, blue: 0.5))
                }
            }
        }
    }
}

struct ActionButtonsView: View {
    @Environment(\.colorScheme) var colorScheme
    
    var buttonBackground: Color {
        colorScheme == .dark ? Color(red: 0.15, green: 0.15, blue: 0.15) : Color(red: 0.9, green: 0.9, blue: 0.9)
    }
    
    var buttonTextColor: Color {
        colorScheme == .dark ? .white : .black
    }
    
    var body: some View {
        HStack(spacing: 12) {
            // Send button (light green background)
            ActionButton(
                title: "Send",
                backgroundColor: Color(red: 0.4, green: 0.9, blue: 0.5),
                textColor: .black
            )
            
            // Add money button
            ActionButton(
                title: "Add money",
                backgroundColor: buttonBackground,
                textColor: buttonTextColor
            )
            
            // Request button
            ActionButton(
                title: "Request",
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
            Text(title)
                .font(.system(size: 14, weight: .semibold))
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

struct MainAccountCardView: View {
    @Environment(\.colorScheme) var colorScheme
    
    var cardBackground: Color {
        colorScheme == .dark ? Color(red: 0.12, green: 0.12, blue: 0.12) : Color(red: 0.98, green: 0.98, blue: 0.98)
    }
    
    var buttonBackground: Color {
        colorScheme == .dark ? Color(red: 0.15, green: 0.15, blue: 0.15) : Color(red: 0.9, green: 0.9, blue: 0.9)
    }
    
    var primaryTextColor: Color {
        colorScheme == .dark ? .white : .black
    }
    
    var secondaryTextColor: Color {
        colorScheme == .dark ? Color(white: 0.7) : Color(white: 0.3)
    }
    
    var tertiaryTextColor: Color {
        colorScheme == .dark ? Color(white: 0.6) : Color(white: 0.4)
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            // Card Header
            HStack {
                Text("Main account")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(primaryTextColor)
                Spacer()
            }
            .padding(.bottom, 16)
            
            // Total Balance in Card
            HStack(alignment: .firstTextBaseline) {
                Text("0.00")
                    .font(.system(size: 28, weight: .bold))
                    .foregroundColor(primaryTextColor)
                Text("CNY")
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(secondaryTextColor)
                Spacer()
            }
            .padding(.bottom, 20)
            
            // Currency Accounts
            VStack(spacing: 16) {
                CurrencyAccountRow(
                    flag: "🇺🇸",
                    currency: "US Dollar",
                    amount: "0.00",
                    code: "USD"
                )
                
                CurrencyAccountRow(
                    flag: "🇨🇳",
                    currency: "Chinese Yuan",
                    amount: "0.00",
                    code: "CNY"
                )
            }
            .padding(.bottom, 16)
            
            // Account Details Button
            Button(action: {}) {
                HStack {
                    Image(systemName: "building.2.fill")
                        .font(.system(size: 14))
                    Text("Account details")
                        .font(.system(size: 14, weight: .medium))
                }
                .foregroundColor(secondaryTextColor)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 12)
                .background {
                    RoundedRectangle(cornerRadius: 8)
                        .fill(buttonBackground)
                }
            }
        }
        .padding(20)
        .background {
            RoundedRectangle(cornerRadius: 16)
                .fill(cardBackground)
        }
    }
}

struct CurrencyAccountRow: View {
    let flag: String
    let currency: String
    let amount: String
    let code: String
    @Environment(\.colorScheme) var colorScheme
    
    var primaryTextColor: Color {
        colorScheme == .dark ? .white : .black
    }
    
    var secondaryTextColor: Color {
        colorScheme == .dark ? Color(white: 0.6) : Color(white: 0.4)
    }
    
    var tertiaryTextColor: Color {
        colorScheme == .dark ? Color(white: 0.5) : Color(white: 0.3)
    }
    
    var body: some View {
        Button(action: {}) {
            HStack {
                Text(flag)
                    .font(.system(size: 24))
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(currency)
                        .font(.system(size: 15, weight: .medium))
                        .foregroundColor(primaryTextColor)
                    Text("\(amount) \(code)")
                        .font(.system(size: 13))
                        .foregroundColor(secondaryTextColor)
                }
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundColor(tertiaryTextColor)
            }
        }
    }
}

struct TasksSectionView: View {
    @Environment(\.colorScheme) var colorScheme
    
    var cardBackground: Color {
        colorScheme == .dark ? Color(red: 0.12, green: 0.12, blue: 0.12) : Color(red: 0.98, green: 0.98, blue: 0.98)
    }
    
    var primaryTextColor: Color {
        colorScheme == .dark ? .white : .black
    }
    
    var secondaryTextColor: Color {
        colorScheme == .dark ? Color(white: 0.6) : Color(white: 0.4)
    }
    
    var iconColor: Color {
        colorScheme == .dark ? Color(white: 0.7) : Color(white: 0.3)
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Tasks")
                .font(.system(size: 18, weight: .semibold))
                .foregroundColor(primaryTextColor)
                .padding(.horizontal, 4)
            
            VStack(alignment: .leading, spacing: 12) {
                HStack(spacing: 12) {
                    Image(systemName: "plus.circle.fill")
                        .font(.system(size: 20))
                        .foregroundColor(iconColor)
                    
                    Image(systemName: "exclamationmark.circle.fill")
                        .font(.system(size: 20))
                        .foregroundColor(.yellow)
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text("500 USD to your account")
                            .font(.system(size: 15, weight: .medium))
                            .foregroundColor(primaryTextColor)
                        Text("Waiting for you to pay")
                            .font(.system(size: 13))
                            .foregroundColor(secondaryTextColor)
                    }
                    
                    Spacer()
                }
                
                Button(action: {}) {
                    Text("Review")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(.black)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 10)
                        .background {
                            Capsule()
                                .fill(Color(red: 0.4, green: 0.9, blue: 0.5))
                        }
                }
            }
            .padding(16)
            .background {
                RoundedRectangle(cornerRadius: 12)
                    .fill(cardBackground)
            }
        }
    }
}

struct TransactionsSectionView: View {
    @Environment(\.colorScheme) var colorScheme
    
    var primaryTextColor: Color {
        colorScheme == .dark ? .white : .black
    }
    
    var secondaryTextColor: Color {
        colorScheme == .dark ? Color(white: 0.6) : Color(white: 0.4)
    }
    
    var iconBackground: Color {
        colorScheme == .dark ? Color(red: 0.15, green: 0.15, blue: 0.15) : Color(red: 0.9, green: 0.9, blue: 0.9)
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("Transactions")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundColor(primaryTextColor)
                
                Spacer()
                
                Button("See all") {
                    // Navigate to transactions
                }
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(Color(red: 0.4, green: 0.9, blue: 0.5))
            }
            .padding(.horizontal, 4)
            
            // Transaction Item
            HStack(spacing: 12) {
                // Icon
                Circle()
                    .fill(iconBackground)
                    .frame(width: 40, height: 40)
                    .overlay {
                        Image(systemName: "arrow.down")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(Color(red: 0.4, green: 0.9, blue: 0.5))
                    }
                
                VStack(alignment: .leading, spacing: 4) {
                    Text("WANG WENTAO")
                        .font(.system(size: 15, weight: .medium))
                        .foregroundColor(primaryTextColor)
                    Text("Today")
                        .font(.system(size: 13))
                        .foregroundColor(secondaryTextColor)
                }
                
                Spacer()
                
                Text("+ 0.00 USD")
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundColor(Color(red: 0.4, green: 0.9, blue: 0.5))
            }
            .padding(.vertical, 8)
        }
    }
}

#Preview {
    HomeView()
        .preferredColorScheme(.dark)
}

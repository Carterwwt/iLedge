//
//  MainAccountCardView.swift
//  iLedge
//
//  Created by Wentao Wang on 2025-11-24.
//


import SwiftUI

struct MainAccountCardView: View {
    @Environment(\.colorScheme) var colorScheme
    
    var cardBackground: Color {
        AppConfig.Colors.cardBackground(for: colorScheme)
    }
    
    var buttonBackground: Color {
        AppConfig.Colors.buttonBackground(for: colorScheme)
    }
    
    var primaryTextColor: Color {
        AppConfig.Colors.primaryText(for: colorScheme)
    }
    
    var secondaryTextColor: Color {
        AppConfig.Colors.tertiaryText(for: colorScheme)
    }
    
    var tertiaryTextColor: Color {
        AppConfig.Colors.secondaryText(for: colorScheme)
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            // Card Header
            HStack {
                Text("home.main.account")
                    .font(AppConfig.Fonts.system(size: AppConfig.Fonts.large, weight: AppConfig.Fonts.semibold))
                    .foregroundColor(primaryTextColor)
                Spacer()
            }
            .padding(.bottom, AppConfig.Spacing.large)
            
            // Total Balance in Card
            HStack(alignment: .firstTextBaseline) {
                Text("0.00")
                    .font(AppConfig.Fonts.system(size: AppConfig.Fonts.headline, weight: AppConfig.Fonts.bold))
                    .foregroundColor(primaryTextColor)
                Text("CNY")
                    .font(AppConfig.Fonts.system(size: AppConfig.Fonts.large, weight: AppConfig.Fonts.medium))
                    .foregroundColor(secondaryTextColor)
                Spacer()
            }
            .padding(.bottom, AppConfig.Spacing.xl)
            
            // Currency Accounts
            VStack(spacing: AppConfig.Spacing.large) {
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
            .padding(.bottom, AppConfig.Spacing.large)
            
            // Account Details Button
            Button(action: {}) {
                HStack {
                    Image(systemName: "building.2.fill")
                        .font(AppConfig.Fonts.system(size: AppConfig.Fonts.body))
                    Text("home.account.details")
                        .font(AppConfig.Fonts.system(size: AppConfig.Fonts.body, weight: AppConfig.Fonts.medium))
                }
                .foregroundColor(secondaryTextColor)
                .frame(maxWidth: .infinity)
                .padding(.vertical, AppConfig.Spacing.medium)
                .background {
                    RoundedRectangle(cornerRadius: AppConfig.CornerRadius.small)
                        .fill(buttonBackground)
                }
            }
        }
        .padding(AppConfig.Spacing.xl)
        .background {
            RoundedRectangle(cornerRadius: AppConfig.CornerRadius.large)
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
        AppConfig.Colors.primaryText(for: colorScheme)
    }
    
    var secondaryTextColor: Color {
        AppConfig.Colors.secondaryText(for: colorScheme)
    }
    
    var tertiaryTextColor: Color {
        AppConfig.Colors.icon(for: colorScheme)
    }
    
    var body: some View {
        Button(action: {}) {
            HStack {
                Text(flag)
                    .font(AppConfig.Fonts.system(size: AppConfig.Fonts.title3))
                
                VStack(alignment: .leading, spacing: AppConfig.Spacing.xs) {
                    Text(currency)
                        .font(AppConfig.Fonts.system(size: AppConfig.Fonts.bodyMedium, weight: AppConfig.Fonts.medium))
                        .foregroundColor(primaryTextColor)
                    Text("\(amount) \(code)")
                        .font(AppConfig.Fonts.system(size: AppConfig.Fonts.body - 1))
                        .foregroundColor(secondaryTextColor)
                }
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .font(AppConfig.Fonts.system(size: AppConfig.Fonts.small, weight: AppConfig.Fonts.semibold))
                    .foregroundColor(tertiaryTextColor)
            }
        }
    }
}

struct TasksSectionView: View {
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
        AppConfig.Colors.tertiaryText(for: colorScheme)
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: AppConfig.Spacing.medium) {
            Text("home.tasks")
                .font(AppConfig.Fonts.system(size: AppConfig.Fonts.title, weight: AppConfig.Fonts.semibold))
                .foregroundColor(primaryTextColor)
                .padding(.horizontal, AppConfig.Spacing.xs)
            
            VStack(alignment: .leading, spacing: AppConfig.Spacing.medium) {
                HStack(spacing: AppConfig.Spacing.medium) {
                    Image(systemName: "plus.circle.fill")
                        .font(AppConfig.Fonts.system(size: AppConfig.Fonts.iconMedium))
                        .foregroundColor(iconColor)
                    
                    Image(systemName: "exclamationmark.circle.fill")
                        .font(AppConfig.Fonts.system(size: AppConfig.Fonts.iconMedium))
                        .foregroundColor(AppConfig.Colors.yellow)
                    
                    VStack(alignment: .leading, spacing: AppConfig.Spacing.xs) {
                        Text("500 USD to your account")
                            .font(AppConfig.Fonts.system(size: AppConfig.Fonts.bodyMedium, weight: AppConfig.Fonts.medium))
                            .foregroundColor(primaryTextColor)
                        Text("home.tasks.waiting.payment")
                            .font(AppConfig.Fonts.system(size: AppConfig.Fonts.body - 1))
                            .foregroundColor(secondaryTextColor)
                    }
                    
                    Spacer()
                }
                
                Button(action: {}) {
                    Text("home.tasks.review")
                        .font(AppConfig.Fonts.system(size: AppConfig.Fonts.body, weight: AppConfig.Fonts.semibold))
                        .foregroundColor(AppConfig.Colors.black)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 10)
                        .background {
                            Capsule()
                                .fill(AppConfig.Colors.accent)
                        }
                }
            }
            .padding(AppConfig.Spacing.large)
            .background {
                RoundedRectangle(cornerRadius: AppConfig.CornerRadius.medium)
                    .fill(cardBackground)
            }
        }
    }
}

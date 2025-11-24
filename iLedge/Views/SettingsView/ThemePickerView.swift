//
//  ThemePickerView.swift
//  iLedge
//
//  Created by Wentao Wang on 2025-11-24.
//


import SwiftUI

// MARK: - Theme Picker view
struct ThemePickerView: View {
    @EnvironmentObject var themeManager: ThemeManager
    @Environment(\.dismiss) var dismiss
    @Environment(\.colorScheme) var colorScheme
    
    var backgroundColor: Color {
        AppConfig.Colors.background(for: colorScheme)
    }
    
    var cardBackground: Color {
        AppConfig.Colors.cardBackground(for: colorScheme)
    }
    
    var primaryTextColor: Color {
        AppConfig.Colors.primaryText(for: colorScheme)
    }
    
    var secondaryTextColor: Color {
        AppConfig.Colors.secondaryText(for: colorScheme)
    }
    
    var radioButtonBorderColor: Color {
        colorScheme == .dark ? Color(white: 0.4) : Color(white: 0.7)
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
                backgroundColor
                    .ignoresSafeArea()
                
                VStack(spacing: 0) {
                    // Theme options
                    VStack(spacing: 0) {
                        // System theme with description
                        ThemeOptionRow(
                            title: AppTheme.system.displayName,
                            description: "Uses light or dark mode depending on your device settings.",
                            isSelected: themeManager.currentTheme == .system,
                            colorScheme: colorScheme,
                            primaryTextColor: primaryTextColor,
                            secondaryTextColor: secondaryTextColor,
                            radioButtonBorderColor: backgroundColor
                        ) {
                            themeManager.setTheme(.system)
                            dismiss()
                        }
                        
                        
                        // Light theme
                        ThemeOptionRow(
                            title: AppTheme.light.displayName,
                            description: nil,
                            isSelected: themeManager.currentTheme == .light,
                            colorScheme: colorScheme,
                            primaryTextColor: primaryTextColor,
                            secondaryTextColor: secondaryTextColor,
                            radioButtonBorderColor: radioButtonBorderColor
                        ) {
                            themeManager.setTheme(.light)
                            dismiss()
                        }
                        
                        
                        // Dark theme
                        ThemeOptionRow(
                            title: AppTheme.dark.displayName,
                            description: nil,
                            isSelected: themeManager.currentTheme == .dark,
                            colorScheme: colorScheme,
                            primaryTextColor: primaryTextColor,
                            secondaryTextColor: secondaryTextColor,
                            radioButtonBorderColor: radioButtonBorderColor
                        ) {
                            themeManager.setTheme(.dark)
                            dismiss()
                        }
                    }
                    .background(backgroundColor)
                    .cornerRadius(AppConfig.CornerRadius.medium)
                    .padding(.horizontal, 16)
                    .padding(.top, 8)

                    Spacer()
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(action: {
                        dismiss()
                    }) {
                        Image(systemName: "xmark")
                            .foregroundColor(
                                AppConfig.Colors.primaryText(for: colorScheme)
                            )
                            .font(.system(size: 11, weight: .medium))
                            .frame(width: 25, height: 25)
                            .background(
                                Color(white: colorScheme == .dark ? 0.25 : 0.9)
                            )
                            .clipShape(Circle())
                    }
                    .buttonStyle(.plain)
                }
                ToolbarItem(placement: .topBarLeading) {
                    Text("settings.appearance")
                        .font(.system(size: 34, weight: .bold))
                        .foregroundColor(primaryTextColor)
                        .padding(.leading, 16)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
            }
            .toolbarBackground(.hidden, for: .navigationBar)
        }
        .presentationDetents([.medium, .large])
    }
}


// MARK: - Theme Option Row

struct ThemeOptionRow: View {
    let title: String
    let description: String?
    let isSelected: Bool
    let colorScheme: ColorScheme
    let primaryTextColor: Color
    let secondaryTextColor: Color
    let radioButtonBorderColor: Color
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack {
                VStack(alignment: .leading, spacing: description != nil ? 4 : 4) {
                    Text(title)
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(primaryTextColor)
                    
                    if let description = description {
                        Text(description)
                            .font(.system(size: 14, weight: .regular))
                            .foregroundColor(secondaryTextColor)
                    }
                }
                
                Spacer()
                
                // Radio button
                ZStack {
                    Circle()
                        .stroke(AppConfig.Colors.secondaryText(for: colorScheme), lineWidth: 1.5)
                        .frame(width: 18, height: 18)
                    if isSelected {
                        Circle()
                            .fill(AppConfig.Colors.primaryText(for: colorScheme))
                            .frame(width: 10, height: 10)
                    }
                }
            }
            .padding(.horizontal, 20)
            .padding(.vertical, description != nil ? 16 : 20)
            .frame(minHeight: description != nil ? nil : 60)
            .contentShape(Rectangle())

        }
        .buttonStyle(ThemeOptionButtonStyle())
    }
}

// MARK: - Theme Option Button Style

struct ThemeOptionButtonStyle: ButtonStyle {
    @Environment(\.colorScheme) var colorScheme
    
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .background(
                configuration.isPressed 
                    ? (colorScheme == .dark ? Color.white.opacity(0.1) : Color.black.opacity(0.05))
                    : Color.clear
            )
            .animation(.easeInOut(duration: 0.1), value: configuration.isPressed)
    }
}


#Preview {
    ThemePickerView()
        .environmentObject(ThemeManager())
        .environmentObject(LocalizationManager())
}

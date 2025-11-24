//
//  SettingsView.swift
//  iLedge
//
//  Created by Wentao Wang on 2025-11-21.
//

import SwiftUI

// MARK: - Main View

struct SettingsView: View {
    @EnvironmentObject var themeManager: ThemeManager
    @EnvironmentObject var localizationManager: LocalizationManager
    @Environment(\.colorScheme) var colorScheme
    @State private var showThemePicker = false
    @State private var showLanguagePicker = false
    
    var backgroundColor: Color {
        colorScheme == .dark ? Color(red: 0.05, green: 0.05, blue: 0.05) : Color(red: 0.95, green: 0.95, blue: 0.95)
    }
    
    var listRowBackground: Color {
        colorScheme == .dark ? Color(red: 0.12, green: 0.12, blue: 0.12) : Color(red: 0.98, green: 0.98, blue: 0.98)
    }
    
    var body: some View {
            ZStack {
                backgroundColor
                    .ignoresSafeArea()
            
            List {
                    
                    // Account Section
                    Section {
                        SettingsRowView(
                            icon: "person.circle",
                            title: "settings.profile",
                            color: AppConfig.Colors.primaryText(for: colorScheme)
                        )
                        .listRowSeparator(.hidden)
                        
                        SettingsRowView(
                            icon: "bell",
                            title: "settings.notifications",
                            color: AppConfig.Colors.primaryText(for: colorScheme)
                        )
                        .listRowSeparator(.hidden)
                    }
                    .listRowBackground(backgroundColor)
                    .listRowInsets(EdgeInsets(top: 8, leading: 10, bottom: 10, trailing: 16))
                    
                    // Preferences Section
                    Section {
                        SettingsRowView(
                            icon: "dollarsign.circle",
                            title: "settings.currency",
                            color: AppConfig.Colors.primaryText(for: colorScheme)
                        )
                        .listRowSeparator(.hidden)
                        
                        SettingsRowView(
                            icon: "calendar",
                            title: "settings.date.format",
                            color: AppConfig.Colors.primaryText(for: colorScheme)
                        )
                        .listRowSeparator(.hidden)
                        
                        Button(action: {
                            showThemePicker = true
                        }) {
                            SettingsRowView(
                                icon: "moon",
                                title: "settings.appearance",
                                color: AppConfig.Colors.primaryText(for: colorScheme)
                            )
                        }
                        .listRowSeparator(.hidden)
                        
                        Button(action: {
                            showLanguagePicker = true
                        }) {
                            SettingsRowView(
                                icon: "globe",
                                title: "settings.language",
                                color: AppConfig.Colors.primaryText(for: colorScheme)
                            )
                        }
                        .listRowSeparator(.hidden)
                    }
                    .listRowBackground(backgroundColor)
                    .listRowInsets(EdgeInsets(top: 4, leading: 10, bottom: 14, trailing: 16))
                    
                    // Data Section
                    Section {
                        SettingsRowView(
                            icon: "square.and.arrow.up",
                            title: "settings.export.data",
                            color: AppConfig.Colors.primaryText(for: colorScheme)
                        )
                        .listRowSeparator(.hidden)
                        
                        SettingsRowView(
                            icon: "icloud",
                            title: "settings.backup.sync",
                            color: AppConfig.Colors.primaryText(for: colorScheme)
                        )
                        .listRowSeparator(.hidden)
                    } header: {
                        Text("settings.data")
                            .font(.system(size: 22, weight: .bold))
                            .foregroundStyle(AppConfig.Colors.primaryText(for: colorScheme))
                            .padding(.bottom, 4)
                    }
                    .listRowBackground(backgroundColor)
                    .listRowInsets(EdgeInsets(top: 4, leading: 10, bottom: 14, trailing: 16))
                    
                    // About Section
                    Section {
                        SettingsRowView(
                            icon: "info.circle",
                            title: "settings.app.version",
                            subtitle: "1.0.0",
                            color: AppConfig.Colors.secondaryText(for: colorScheme)
                        )
                        .listRowSeparator(.hidden)
                        
                        SettingsRowView(
                            icon: "doc.text.fill",
                            title: "settings.terms.privacy",
                            color: AppConfig.Colors.secondaryText(for: colorScheme)
                        )
                        .listRowSeparator(.hidden)
                    } header: {
                        Text("settings.about")
                            .font(.system(size: 22, weight: .bold))
                            .foregroundStyle(AppConfig.Colors.primaryText(for: colorScheme))
                            .padding(.bottom, 4)
                    }
                    .listRowBackground(backgroundColor)
                    .listRowInsets(EdgeInsets(top: 4, leading: 10, bottom: 14, trailing: 16))
                }
                .scrollContentBackground(.hidden)
                .listStyle(.insetGrouped)
            }
            .navigationTitle("settings.title")
            .navigationBarTitleDisplayMode(.large)
            .sheet(isPresented: $showThemePicker) {
                ThemePickerView()
                    .environmentObject(themeManager)
            }
            .sheet(isPresented: $showLanguagePicker) {
                LanguagePickerView()
                    .environmentObject(localizationManager)
            }
    }
}

// MARK: - Settings Row

struct SettingsRowView: View {
    let icon: String
    let title: String
    var subtitle: String? = nil
    let color: Color
    @Environment(\.colorScheme) var colorScheme
    
    var iconBackgroundColor: Color {
        colorScheme == .dark ? Color.black : Color.white.opacity(0.01)
    }
    
    var body: some View {
        HStack(spacing: 12) {
            ZStack {
                Circle()
                    .stroke(AppConfig.Colors.secondaryText(for: colorScheme), lineWidth: 0.5)
                    .frame(width: 40, height: 40)
                
                Image(systemName: icon)
                    .font(.system(size: 18, weight: .medium))
                    .foregroundColor(color)
            }
            
            VStack(alignment: .leading, spacing: 1) {
                Text(LocalizedStringKey(title))
                    .foregroundColor(AppConfig.Colors.primaryText(for: colorScheme))
                    .font(.system(size: 18, weight: .medium))
                
                if let subtitle = subtitle {
                    Text(subtitle)
                        .font(.caption)
                        .foregroundColor(AppConfig.Colors.secondaryText(for: colorScheme))
                }
            }
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .font(.system(size: 14))
                .foregroundColor(AppConfig.Colors.icon(for: colorScheme))
        }
        .padding(.vertical, 4)
    }
}

// MARK: - Language Picker View

struct LanguagePickerView: View {
    @EnvironmentObject var localizationManager: LocalizationManager
    @Environment(\.dismiss) var dismiss
    @Environment(\.colorScheme) var colorScheme
    @State private var showRestartAlert = false
    
    var backgroundColor: Color {
        AppConfig.Colors.background(for: colorScheme)
    }
    
    var cardBackground: Color {
        AppConfig.Colors.cardBackground(for: colorScheme)
    }
    
    var primaryTextColor: Color {
        AppConfig.Colors.primaryText(for: colorScheme)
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
                    // Language options
                    VStack(spacing: 0) {
                        ForEach(Array(AppLanguage.allCases.enumerated()), id: \.element.id) { index, language in
                            LanguageOptionRow(
                                title: language.displayName,
                                isSelected: localizationManager.currentLanguage == language,
                                colorScheme: colorScheme,
                                primaryTextColor: primaryTextColor,
                                radioButtonBorderColor: radioButtonBorderColor
                            ) {
                                if language != localizationManager.currentLanguage {
                                    showRestartAlert = true
                                    localizationManager.currentLanguage = language
                                }
                            }
                            
                            if index < AppLanguage.allCases.count - 1 {
                                Divider()
                                    .padding(.leading, 20)
                                    .background(radioButtonBorderColor.opacity(0.3))
                            }
                        }
                    }
                    .background(cardBackground)
                    .cornerRadius(AppConfig.CornerRadius.medium)
                    .padding(.horizontal, 16)
                    .padding(.top, 8)
                    
                    Spacer()
                }
            }
            .navigationTitle("settings.language")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        dismiss()
                    }) {
                        Image(systemName: "xmark")
                            .foregroundColor(AppConfig.Colors.accent)
                            .font(.system(size: 13, weight: .medium))
                            .frame(width: 28, height: 28)
                            .background(Color(white: colorScheme == .dark ? 0.25 : 0.9))
                            .clipShape(Circle())
                    }
                }
            }
            .alert("language.restart.required", isPresented: $showRestartAlert) {
                Button("common.ok") {
                    dismiss()
                }
            } message: {
                Text("language.restart.message")
            }
        }
        .presentationDetents([.medium, .large])
    }
}

// MARK: - Language Option Row

struct LanguageOptionRow: View {
    let title: String
    let isSelected: Bool
    let colorScheme: ColorScheme
    let primaryTextColor: Color
    let radioButtonBorderColor: Color
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack {
                Text(title)
                    .font(.system(size: 16, weight: .regular))
                    .foregroundColor(primaryTextColor)
                
                Spacer()
                    .frame(minWidth: 0)
                
                // Radio button
                ZStack {
                    Circle()
                        .stroke(radioButtonBorderColor, lineWidth: 1.5)
                        .frame(width: 22, height: 22)
                    
                    if isSelected {
                        Circle()
                            .fill(AppConfig.Colors.accent)
                            .frame(width: 14, height: 14)
                    }
                }
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 16)
            .contentShape(Rectangle())
        }
        .buttonStyle(LanguageOptionButtonStyle())
    }
}

// MARK: - Language Option Button Style

struct LanguageOptionButtonStyle: ButtonStyle {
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
    SettingsView()
        .environmentObject(ThemeManager())
        .environmentObject(LocalizationManager())
}


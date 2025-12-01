//
//  LanguagePickerView.swift
//  iLedge
//
//  Created by Wentao Wang on 2025-12-01.
//

import SwiftUI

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

//#Preview {
//    LanguagePickerView()
//        .environmentObject(LocalizationManager())
//}



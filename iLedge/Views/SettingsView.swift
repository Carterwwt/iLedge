//
//  SettingsView.swift
//  iLedge
//
//  Created by Wentao Wang on 2025-11-21.
//

import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var themeManager: ThemeManager
    @Environment(\.colorScheme) var colorScheme
    @State private var showThemePicker = false
    
    var backgroundColor: Color {
        colorScheme == .dark ? Color(red: 0.05, green: 0.05, blue: 0.05) : Color(red: 0.95, green: 0.95, blue: 0.95)
    }
    
    var listRowBackground: Color {
        colorScheme == .dark ? Color(red: 0.12, green: 0.12, blue: 0.12) : Color(red: 0.98, green: 0.98, blue: 0.98)
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
                backgroundColor
                    .ignoresSafeArea()
                
                List {
                    // Account Section
                    Section {
                        SettingsRowView(
                            icon: "person.circle.fill",
                            title: "Profile",
                            color: Color(red: 0.4, green: 0.9, blue: 0.5)
                        )
                        
                        SettingsRowView(
                            icon: "bell.fill",
                            title: "Notifications",
                            color: Color(red: 0.4, green: 0.9, blue: 0.5)
                        )
                    }
                    .listRowBackground(listRowBackground)
                    
                    // Preferences Section
                    Section("Preferences") {
                        SettingsRowView(
                            icon: "dollarsign.circle.fill",
                            title: "Currency",
                            subtitle: "USD",
                            color: Color(red: 0.4, green: 0.9, blue: 0.5)
                        )
                        
                        SettingsRowView(
                            icon: "calendar",
                            title: "Date Format",
                            subtitle: "MM/DD/YYYY",
                            color: Color(red: 0.4, green: 0.9, blue: 0.5)
                        )
                        
                        Button(action: {
                            showThemePicker = true
                        }) {
                            SettingsRowView(
                                icon: "moon.fill",
                                title: "Appearance",
                                subtitle: themeManager.currentTheme.displayName,
                                color: Color(red: 0.4, green: 0.9, blue: 0.5)
                            )
                        }
                    }
                    .listRowBackground(listRowBackground)
                    
                    // Data Section
                    Section("Data") {
                        SettingsRowView(
                            icon: "square.and.arrow.up.fill",
                            title: "Export Data",
                            color: Color(red: 0.4, green: 0.9, blue: 0.5)
                        )
                        
                        SettingsRowView(
                            icon: "icloud.fill",
                            title: "Backup & Sync",
                            color: Color(red: 0.4, green: 0.9, blue: 0.5)
                        )
                    }
                    .listRowBackground(listRowBackground)
                    
                    // About Section
                    Section("About") {
                        SettingsRowView(
                            icon: "info.circle.fill",
                            title: "App Version",
                            subtitle: "1.0.0",
                            color: colorScheme == .dark ? Color(white: 0.6) : Color(white: 0.4)
                        )
                        
                        SettingsRowView(
                            icon: "doc.text.fill",
                            title: "Terms & Privacy",
                            color: colorScheme == .dark ? Color(white: 0.6) : Color(white: 0.4)
                        )
                    }
                    .listRowBackground(listRowBackground)
                }
                .scrollContentBackground(.hidden)
                .listStyle(.insetGrouped)
            }
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.large)
            .sheet(isPresented: $showThemePicker) {
                ThemePickerView()
                    .environmentObject(themeManager)
            }
        }
    }
}

struct ThemePickerView: View {
    @EnvironmentObject var themeManager: ThemeManager
    @Environment(\.dismiss) var dismiss
    @Environment(\.colorScheme) var colorScheme
    
    var backgroundColor: Color {
        colorScheme == .dark ? Color(red: 0.05, green: 0.05, blue: 0.05) : Color(red: 0.95, green: 0.95, blue: 0.95)
    }
    
    var listRowBackground: Color {
        colorScheme == .dark ? Color(red: 0.12, green: 0.12, blue: 0.12) : Color(red: 0.98, green: 0.98, blue: 0.98)
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
                backgroundColor
                    .ignoresSafeArea()
                
                List {
                    ForEach(AppTheme.allCases, id: \.self) { theme in
                        Button(action: {
                            themeManager.setTheme(theme)
                            dismiss()
                        }) {
                            HStack {
                                Text(theme.displayName)
                                    .foregroundColor(colorScheme == .dark ? .white : .black)
                                
                                Spacer()
                                
                                if themeManager.currentTheme == theme {
                                    Image(systemName: "checkmark")
                                        .foregroundColor(Color(red: 0.4, green: 0.9, blue: 0.5))
                                }
                            }
                        }
                        .listRowBackground(listRowBackground)
                    }
                }
                .scrollContentBackground(.hidden)
                .listStyle(.insetGrouped)
            }
            .navigationTitle("Appearance")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
        }
    }
}

struct SettingsRowView: View {
    let icon: String
    let title: String
    var subtitle: String? = nil
    let color: Color
    @Environment(\.colorScheme) var colorScheme
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.title3)
                .foregroundColor(color)
                .frame(width: 30)
            
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .foregroundColor(colorScheme == .dark ? .white : .black)
                
                if let subtitle = subtitle {
                    Text(subtitle)
                        .font(.caption)
                        .foregroundColor(colorScheme == .dark ? Color(white: 0.6) : Color(white: 0.4))
                }
            }
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .font(.caption)
                .foregroundColor(colorScheme == .dark ? Color(white: 0.5) : Color(white: 0.3))
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    SettingsView()
        .environmentObject(ThemeManager())
}


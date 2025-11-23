//
//  MainTabView.swift
//  iLedge
//
//  Created by Wentao Wang on 2025-11-21.
//

import SwiftUI
import UIKit

struct MainTabView: View {
    @State private var selectedTab = 0
    @Environment(\.colorScheme) var colorScheme
    @EnvironmentObject var themeManager: ThemeManager
    @State private var currentColorScheme: ColorScheme?
    
    var body: some View {
        TabView(selection: $selectedTab) {
            HomeView()
                .tabItem {
                    Label("Home", systemImage: "house")
                }
                .tag(0)
            
            TransactionsView()
                .tabItem {
                    Label("Assets", systemImage: "list.bullet.rectangle")
                }
                .tag(1)
            
            ReportsView()
                .tabItem {
                    Label("Reports", systemImage: "chart.bar")
                }
                .tag(2)
            
            SettingsView()
                .tabItem {
                    Label("Settings", systemImage: "gearshape")
                }
                .tag(3)
        }
        .tint(Color(red: 0.4, green: 0.9, blue: 0.5)) // WISE light green accent
        .onAppear {
            currentColorScheme = colorScheme
            configureTabBarAppearance()
        }
        .onChange(of: colorScheme) {
            currentColorScheme = colorScheme
            configureTabBarAppearance()
        }
        .onChange(of: themeManager.currentTheme) {
            // When theme changes, reconfigure tab bar
            configureTabBarAppearance()
        }
        .onReceive(NotificationCenter.default.publisher(for: UIApplication.willEnterForegroundNotification)) { _ in
            // Reconfigure when app comes to foreground (system theme might have changed)
            configureTabBarAppearance()
        }
        .background(TabBarThemeObserver(colorScheme: colorScheme, onThemeChange: {
            configureTabBarAppearance()
        }))
    }
    
    private func configureTabBarAppearance() {
        // Get the actual current color scheme - use system if theme is set to system
        let effectiveColorScheme: ColorScheme
        if themeManager.currentTheme == .system {
            // When following system, use the actual system color scheme
            effectiveColorScheme = colorScheme
        } else {
            // When using manual theme, use the theme's color scheme
            effectiveColorScheme = themeManager.currentTheme == .dark ? .dark : .light
        }
        
        let isDark = effectiveColorScheme == .dark
        
        if #available(iOS 18.0, *) {
            let appearance = UITabBarAppearance()
            appearance.configureWithTransparentBackground()
            
            if isDark {
                // Dark liquid glass effect
                appearance.backgroundEffect = UIBlurEffect(style: .systemMaterialDark)
                appearance.backgroundColor = UIColor.black.withAlphaComponent(0.7)
                
                // Normal (unselected) tab items - lighter gray
                appearance.stackedLayoutAppearance.normal.iconColor = UIColor.white
                appearance.stackedLayoutAppearance.normal.titleTextAttributes = [
                    .foregroundColor: UIColor.white,
                    .font: UIFont.systemFont(ofSize: 10, weight: .regular)
                ]
                
                // Selected tab item - white
                appearance.stackedLayoutAppearance.selected.iconColor = UIColor.white
                appearance.stackedLayoutAppearance.selected.titleTextAttributes = [
                    .foregroundColor: UIColor.white,
                    .font: UIFont.systemFont(ofSize: 10, weight: .semibold)
                ]
            } else {
                // Light theme
                appearance.backgroundEffect = UIBlurEffect(style: .systemMaterial)
                appearance.backgroundColor = UIColor.white.withAlphaComponent(0.2)
                
                // Normal (unselected) tab items - darker gray
                appearance.stackedLayoutAppearance.normal.iconColor = UIColor(white: 0.3, alpha: 1.0)
                appearance.stackedLayoutAppearance.normal.titleTextAttributes = [
                    .foregroundColor: UIColor(white: 0.3, alpha: 1.0),
                    .font: UIFont.systemFont(ofSize: 10, weight: .medium)
                ]
                
                // Selected tab item - black
                appearance.stackedLayoutAppearance.selected.iconColor = UIColor.black
                appearance.stackedLayoutAppearance.selected.titleTextAttributes = [
                    .foregroundColor: UIColor.black,
                    .font: UIFont.systemFont(ofSize: 10, weight: .regular)
                ]
            }
            
            appearance.stackedLayoutAppearance.normal.titlePositionAdjustment = UIOffset(horizontal: 0, vertical: -2)
            appearance.stackedLayoutAppearance.selected.titlePositionAdjustment = UIOffset(horizontal: 0, vertical: -2)
            
            UITabBar.appearance().standardAppearance = appearance
            UITabBar.appearance().scrollEdgeAppearance = appearance
        } else {
            // Fallback for iOS 17 and earlier
            let appearance = UITabBarAppearance()
            appearance.configureWithOpaqueBackground()
            
            if isDark {
                appearance.backgroundColor = UIColor(red: 0.1, green: 0.1, blue: 0.1, alpha: 1.0)
                appearance.stackedLayoutAppearance.normal.iconColor = UIColor(white: 0.7, alpha: 1.0)
                appearance.stackedLayoutAppearance.normal.titleTextAttributes = [
                    .foregroundColor: UIColor(white: 0.7, alpha: 1.0)
                ]
                appearance.stackedLayoutAppearance.selected.iconColor = UIColor.white
                appearance.stackedLayoutAppearance.selected.titleTextAttributes = [
                    .foregroundColor: UIColor.white
                ]
            } else {
                appearance.backgroundColor = UIColor(red: 0.98, green: 0.98, blue: 0.98, alpha: 1.0)
                appearance.stackedLayoutAppearance.normal.iconColor = UIColor(white: 0.3, alpha: 1.0)
                appearance.stackedLayoutAppearance.normal.titleTextAttributes = [
                    .foregroundColor: UIColor(white: 0.3, alpha: 1.0)
                ]
                appearance.stackedLayoutAppearance.selected.iconColor = UIColor.black
                appearance.stackedLayoutAppearance.selected.titleTextAttributes = [
                    .foregroundColor: UIColor.black
                ]
            }
            
            UITabBar.appearance().standardAppearance = appearance
            UITabBar.appearance().scrollEdgeAppearance = appearance
        }
    }
}

// Helper view to observe system theme changes
struct TabBarThemeObserver: UIViewControllerRepresentable {
    let colorScheme: ColorScheme
    let onThemeChange: () -> Void
    
    func makeUIViewController(context: Context) -> ThemeObserverViewController {
        ThemeObserverViewController(onThemeChange: onThemeChange)
    }
    
    func updateUIViewController(_ uiViewController: ThemeObserverViewController, context: Context) {
        uiViewController.onThemeChange = onThemeChange
        uiViewController.checkThemeChange()
    }
}

class ThemeObserverViewController: UIViewController {
    var onThemeChange: () -> Void
    private var previousUserInterfaceStyle: UIUserInterfaceStyle?
    
    init(onThemeChange: @escaping () -> Void) {
        self.onThemeChange = onThemeChange
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.isHidden = true
        view.backgroundColor = .clear
        previousUserInterfaceStyle = traitCollection.userInterfaceStyle
        
        if #available(iOS 17.0, *) {
            registerForTraitChanges([UITraitUserInterfaceStyle.self], action: #selector(handleTraitChange))
        }
    }
    
    @available(iOS 17.0, *)
    @objc private func handleTraitChange() {
        checkThemeChange()
    }
    
    @available(iOS, deprecated: 17.0, message: "Use registerForTraitChanges instead")
    override func traitCollectionDidChange(_ previousTraitCollection: UITraitCollection?) {
        super.traitCollectionDidChange(previousTraitCollection)
        if #unavailable(iOS 17.0) {
            checkThemeChange()
        }
    }
    
    func checkThemeChange() {
        let currentUserInterfaceStyle = traitCollection.userInterfaceStyle
        if let previous = previousUserInterfaceStyle,
           previous != currentUserInterfaceStyle {
            DispatchQueue.main.async {
                self.onThemeChange()
            }
        }
        previousUserInterfaceStyle = currentUserInterfaceStyle
    }
}

#Preview {
    MainTabView()
        .environmentObject(ThemeManager())
}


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
    @EnvironmentObject var localizationManager: LocalizationManager
    
    var body: some View {
        TabView(selection: $selectedTab) {
            HomeView(selectedTab: $selectedTab)
                .tabItem {
                    Label("tab.home", systemImage: "house")
                }
                .tag(0)
            
            TransactionsView()
                .tabItem {
                    Label("tab.assets", systemImage: "list.bullet.rectangle")
                }
                .tag(1)
            
            ReportsView()
                .tabItem {
                    Label("tab.reports", systemImage: "chart.bar")
                }
                .tag(2)
        }
        .onAppear {
            configureTabBarAppearance()
            refreshTabBarAppearance()
        }
        .onChange(of: colorScheme) {
            // When system color scheme changes, reconfigure tab bar
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                configureTabBarAppearance()
                refreshTabBarAppearance()
            }
        }
        .onChange(of: themeManager.currentTheme) {
            // When theme changes, reconfigure tab bar with a slight delay to ensure view updates
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                configureTabBarAppearance()
                refreshTabBarAppearance()
            }
        }
        .onReceive(NotificationCenter.default.publisher(for: UIApplication.willEnterForegroundNotification)) { _ in
            // Reconfigure when app comes to foreground (system theme might have changed)
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                configureTabBarAppearance()
                refreshTabBarAppearance()
            }
        }
        .background(TabBarThemeObserver(colorScheme: colorScheme, onThemeChange: {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                configureTabBarAppearance()
                refreshTabBarAppearance()
            }
        }))
    }
    
    private func configureTabBarAppearance() {
        // Determine the effective color scheme based on theme setting
        let colorDerived: ColorScheme
        
        switch themeManager.currentTheme {
        case .dark:
            colorDerived = .dark
        case .light:
            colorDerived = .light
        case .system:
            // When following system, use the current system color scheme
            colorDerived = colorScheme
        }

        // If liquid glass is available, use it
        if #available(iOS 18.0, *) {
            let appearance: UITabBarAppearance = UITabBarAppearance()
            appearance.configureWithTransparentBackground()
            
            if colorDerived == .dark {
                // Dark liquid glass effect
                appearance.backgroundEffect = UIBlurEffect(style: .systemMaterialDark)
                appearance.backgroundColor = AppConfig.Colors.tabBarBackgroundUIColor(for: colorDerived)
                
                // Normal (unselected) tab items
                appearance.stackedLayoutAppearance.normal.iconColor = AppConfig.Colors.tabBarNormalIconUIColor(for: colorDerived)
                appearance.stackedLayoutAppearance.normal.titleTextAttributes = [
                    .foregroundColor: AppConfig.Colors.tabBarNormalTextUIColor(for: colorDerived),
                    .font: AppConfig.Fonts.uiSystem(size: AppConfig.Fonts.caption, weight: AppConfig.Fonts.uiRegular)
                ]
                
                // Selected tab item
                appearance.stackedLayoutAppearance.selected.iconColor = AppConfig.Colors.tabBarSelectedIconUIColor(for: colorDerived)
                appearance.stackedLayoutAppearance.selected.titleTextAttributes = [
                    .foregroundColor: AppConfig.Colors.tabBarSelectedTextUIColor(for: colorDerived),
                    .font: AppConfig.Fonts.uiSystem(size: AppConfig.Fonts.caption, weight: AppConfig.Fonts.uiSemibold)
                ]
            } else {
                // Light theme
                appearance.backgroundEffect = UIBlurEffect(style: .systemMaterial)
                appearance.backgroundColor = AppConfig.Colors.tabBarBackgroundUIColor(for: colorDerived)
                
                // Normal (unselected) tab items
                appearance.stackedLayoutAppearance.normal.iconColor = AppConfig.Colors.tabBarNormalIconUIColor(for: colorDerived)
                appearance.stackedLayoutAppearance.normal.titleTextAttributes = [
                    .foregroundColor: AppConfig.Colors.tabBarNormalTextUIColor(for: colorDerived),
                    .font: AppConfig.Fonts.uiSystem(size: AppConfig.Fonts.caption, weight: AppConfig.Fonts.uiMedium)
                ]
                
                // Selected tab item
                appearance.stackedLayoutAppearance.selected.iconColor = AppConfig.Colors.tabBarSelectedIconUIColor(for: colorDerived)
                appearance.stackedLayoutAppearance.selected.titleTextAttributes = [
                    .foregroundColor: AppConfig.Colors.tabBarSelectedTextUIColor(for: colorDerived),
                    .font: AppConfig.Fonts.uiSystem(size: AppConfig.Fonts.caption, weight: AppConfig.Fonts.uiRegular)
                ]
            }
            
            appearance.stackedLayoutAppearance.normal.titlePositionAdjustment = UIOffset(horizontal: 0, vertical: 1)
            appearance.stackedLayoutAppearance.selected.titlePositionAdjustment = UIOffset(horizontal: 0, vertical: 1)
            
            UITabBar.appearance().standardAppearance = appearance
            UITabBar.appearance().scrollEdgeAppearance = appearance
        } else {
            // Fallback for iOS 17 and earlier
            let appearance = UITabBarAppearance()
            appearance.configureWithOpaqueBackground()
            
            if colorDerived == .dark {
                appearance.backgroundColor = AppConfig.Colors.tabBarBackgroundUIColor(for: colorDerived)
                appearance.stackedLayoutAppearance.normal.iconColor = AppConfig.Colors.tabBarNormalIconUIColor(for: colorDerived)
                appearance.stackedLayoutAppearance.normal.titleTextAttributes = [
                    .foregroundColor: AppConfig.Colors.tabBarNormalTextUIColor(for: colorDerived)
                ]
                appearance.stackedLayoutAppearance.selected.iconColor = AppConfig.Colors.tabBarSelectedIconUIColor(for: colorDerived)
                appearance.stackedLayoutAppearance.selected.titleTextAttributes = [
                    .foregroundColor: AppConfig.Colors.tabBarSelectedTextUIColor(for: colorDerived)
                ]
            } else {
                appearance.backgroundColor = AppConfig.Colors.tabBarBackgroundUIColor(for: colorDerived)
                appearance.stackedLayoutAppearance.normal.iconColor = AppConfig.Colors.tabBarNormalIconUIColor(for: colorDerived)
                appearance.stackedLayoutAppearance.normal.titleTextAttributes = [
                    .foregroundColor: AppConfig.Colors.tabBarNormalTextUIColor(for: colorDerived)
                ]
                appearance.stackedLayoutAppearance.selected.iconColor = AppConfig.Colors.tabBarSelectedIconUIColor(for: colorDerived)
                appearance.stackedLayoutAppearance.selected.titleTextAttributes = [
                    .foregroundColor: AppConfig.Colors.tabBarSelectedTextUIColor(for: colorDerived)
                ]
            }
            
            UITabBar.appearance().standardAppearance = appearance
            UITabBar.appearance().scrollEdgeAppearance = appearance
        }
    }
    
    private func refreshTabBarAppearance() {
        // Force refresh the actual tab bar instance in the view hierarchy
        // Use a slightly longer delay to ensure the view hierarchy is updated
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) {
            if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
               let window = windowScene.windows.first {
                // Find the tab bar controller by traversing the view hierarchy
                func findTabBarController(in viewController: UIViewController?) -> UITabBarController? {
                    guard let vc = viewController else { return nil }
                    
                    // Check if this is a tab bar controller
                    if let tab = vc as? UITabBarController {
                        return tab
                    }
                    
                    // Check children
                    for child in vc.children {
                        if let tab = findTabBarController(in: child) {
                            return tab
                        }
                    }
                    
                    // Check presented view controller
                    if let presented = vc.presentedViewController,
                       let tab = findTabBarController(in: presented) {
                        return tab
                    }
                    
                    return nil
                }
                
                if let tabBarController = findTabBarController(in: window.rootViewController) {
                    let tabBar = tabBarController.tabBar
                    
                    // Apply the appearance from the global appearance to the instance
                    // Create a new appearance object to ensure it's applied
                    let standardAppearance = UITabBar.appearance().standardAppearance
                    let scrollEdgeAppearance = UITabBar.appearance().scrollEdgeAppearance
                    
                    tabBar.standardAppearance = standardAppearance
                    if let scrollAppearance = scrollEdgeAppearance {
                        tabBar.scrollEdgeAppearance = scrollAppearance
                    }
                    
                    // Force the tab bar to update
                    tabBar.setNeedsLayout()
                    tabBar.layoutIfNeeded()
                    
                    // Trigger a visual update
                    tabBar.isHidden = true
                    tabBar.isHidden = false
                }
            }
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
        .environmentObject(LocalizationManager())
}


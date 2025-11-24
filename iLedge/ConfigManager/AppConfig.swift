//
//  AppConfig.swift
//  iLedge
//
//  Created by Wentao Wang on 2025-11-21.
//

import SwiftUI
import UIKit

struct AppConfig {
    
    // MARK: - Colors
    
    struct Colors {
        // Accent color (WISE light green)
        static let accent = Color(red: 159/255, green: 232/255, blue: 112/255)
        static let accentUIColor = UIColor(red: 0.4, green: 0.9, blue: 0.5, alpha: 1.0)
        
        // Background colors
        static func background(for colorScheme: ColorScheme) -> Color {
            colorScheme == .dark 
                ? Color(red: 0.05, green: 0.05, blue: 0.05)
                : Color(red: 0.95, green: 0.95, blue: 0.95)
        }
        
        static func backgroundUIColor(for colorScheme: ColorScheme) -> UIColor {
            colorScheme == .dark
                ? UIColor(red: 0.05, green: 0.05, blue: 0.05, alpha: 1.0)
                : UIColor(red: 0.95, green: 0.95, blue: 0.95, alpha: 1.0)
        }
        
        // Card background colors
        static func cardBackground(for colorScheme: ColorScheme) -> Color {
            colorScheme == .dark
                ? Color(red: 0.12, green: 0.12, blue: 0.12)
                : Color(red: 0.98, green: 0.98, blue: 0.98)
        }
        
        static func cardBackgroundUIColor(for colorScheme: ColorScheme) -> UIColor {
            colorScheme == .dark
                ? UIColor(red: 0.12, green: 0.12, blue: 0.12, alpha: 1.0)
                : UIColor(red: 0.98, green: 0.98, blue: 0.98, alpha: 1.0)
        }
        
        // Button background colors
        static func buttonBackground(for colorScheme: ColorScheme) -> Color {
            colorScheme == .dark
                ? Color(red: 0.15, green: 0.15, blue: 0.15)
                : Color(red: 0.9, green: 0.9, blue: 0.9)
        }
        
        static func buttonBackgroundUIColor(for colorScheme: ColorScheme) -> UIColor {
            colorScheme == .dark
                ? UIColor(red: 0.15, green: 0.15, blue: 0.15, alpha: 1.0)
                : UIColor(red: 0.9, green: 0.9, blue: 0.9, alpha: 1.0)
        }
        
        // Profile/icon background colors
        static func profileBackground(for colorScheme: ColorScheme) -> Color {
            colorScheme == .dark
                ? Color(red: 0.2, green: 0.2, blue: 0.2)
                : Color(red: 0.85, green: 0.85, blue: 0.85)
        }
        
        // Text colors
        static func primaryText(for colorScheme: ColorScheme) -> Color {
            colorScheme == .dark ? .white : .black
        }
        
        static func primaryTextUIColor(for colorScheme: ColorScheme) -> UIColor {
            colorScheme == .dark ? .white : .black
        }
        
        static func secondaryText(for colorScheme: ColorScheme) -> Color {
            colorScheme == .dark
                ? Color(white: 0.6)
                : Color(white: 0.4)
        }
        
        static func secondaryTextUIColor(for colorScheme: ColorScheme) -> UIColor {
            colorScheme == .dark
                ? UIColor(white: 0.6, alpha: 1.0)
                : UIColor(white: 0.4, alpha: 1.0)
        }
        
        static func tertiaryText(for colorScheme: ColorScheme) -> Color {
            colorScheme == .dark
                ? Color(white: 0.7)
                : Color(white: 0.3)
        }
        
        static func tertiaryTextUIColor(for colorScheme: ColorScheme) -> UIColor {
            colorScheme == .dark
                ? UIColor(white: 0.7, alpha: 1.0)
                : UIColor(white: 0.3, alpha: 1.0)
        }
        
        // Icon colors
        static func icon(for colorScheme: ColorScheme) -> Color {
            colorScheme == .dark
                ? Color(white: 0.5)
                : Color(white: 0.3)
        }
        
        static func iconUIColor(for colorScheme: ColorScheme) -> UIColor {
            colorScheme == .dark
                ? UIColor(white: 0.5, alpha: 1.0)
                : UIColor(white: 0.3, alpha: 1.0)
        }
        
        // Tab bar colors
        static func tabBarBackgroundUIColor(for colorScheme: ColorScheme) -> UIColor {
            if #available(iOS 18.0, *) {
                return colorScheme == .dark
                    ? UIColor.black.withAlphaComponent(0.7)
                    : UIColor.white.withAlphaComponent(0.2)
            } else {
                return colorScheme == .dark
                    ? UIColor(red: 0.1, green: 0.1, blue: 0.1, alpha: 1.0)
                    : UIColor(red: 0.98, green: 0.98, blue: 0.98, alpha: 1.0)
            }
        }
        
        static func tabBarNormalIconUIColor(for colorScheme: ColorScheme) -> UIColor {
            colorScheme == .dark
                ? UIColor.white
                : UIColor(white: 0.3, alpha: 1.0)
        }
        
        static func tabBarSelectedIconUIColor(for colorScheme: ColorScheme) -> UIColor {
            colorScheme == .dark
                ? UIColor.white
                : UIColor.black
        }
        
        static func tabBarNormalTextUIColor(for colorScheme: ColorScheme) -> UIColor {
            colorScheme == .dark
                ? UIColor.white
                : UIColor(white: 0.3, alpha: 1.0)
        }
        
        static func tabBarSelectedTextUIColor(for colorScheme: ColorScheme) -> UIColor {
            colorScheme == .dark
                ? UIColor.white
                : UIColor.black
        }
        
        // Special colors
        static let yellow = Color.yellow
        static let black = Color.black
        static let white = Color.white
    }
    
    // MARK: - Fonts
    
    struct Fonts {
        // Font sizes
        static let caption: CGFloat = 10
        static let small: CGFloat = 12
        static let body: CGFloat = 14
        static let bodyMedium: CGFloat = 15
        static let large: CGFloat = 16
        static let title: CGFloat = 18
        static let title2: CGFloat = 20
        static let title3: CGFloat = 24
        static let headline: CGFloat = 28
        static let display: CGFloat = 42
        
        // Icon sizes
        static let iconSmall: CGFloat = 16
        static let iconMedium: CGFloat = 20
        static let iconLarge: CGFloat = 24
        static let iconXLarge: CGFloat = 40
        static let iconXXLarge: CGFloat = 50
        static let iconHuge: CGFloat = 60
        
        // Font weights
        static let regular = Font.Weight.regular
        static let medium = Font.Weight.medium
        static let semibold = Font.Weight.semibold
        static let bold = Font.Weight.bold
        
        // UIFont weights
        static let uiRegular = UIFont.Weight.regular
        static let uiMedium = UIFont.Weight.medium
        static let uiSemibold = UIFont.Weight.semibold
        static let uiBold = UIFont.Weight.bold
        
        // Convenience font methods
        static func system(size: CGFloat, weight: Font.Weight = .regular) -> Font {
            .system(size: size, weight: weight)
        }
        
        static func uiSystem(size: CGFloat, weight: UIFont.Weight = .regular) -> UIFont {
            .systemFont(ofSize: size, weight: weight)
        }
    }
    
    // MARK: - Spacing
    
    struct Spacing {
        static let xs: CGFloat = 4
        static let small: CGFloat = 8
        static let medium: CGFloat = 12
        static let large: CGFloat = 16
        static let xl: CGFloat = 20
        static let xxl: CGFloat = 24
    }
    
    // MARK: - Corner Radius
    
    struct CornerRadius {
        static let small: CGFloat = 8
        static let medium: CGFloat = 12
        static let large: CGFloat = 16
    }
}


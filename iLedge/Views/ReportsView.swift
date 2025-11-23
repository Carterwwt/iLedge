//
//  ReportsView.swift
//  iLedge
//
//  Created by Wentao Wang on 2025-11-21.
//

import SwiftUI

struct ReportsView: View {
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
                    VStack(spacing: 24) {
                        // Summary Cards
                        HStack(spacing: 16) {
                            SummaryCardView(
                                title: "This Month",
                                amount: "$0.00",
                                change: "+0%",
                                color: Color(red: 0.4, green: 0.9, blue: 0.5)
                            )
                            
                            SummaryCardView(
                                title: "Last Month",
                                amount: "$0.00",
                                change: "+0%",
                                color: Color(red: 0.4, green: 0.9, blue: 0.5)
                            )
                        }
                        .padding(.horizontal)
                        
                        // Chart Placeholder
                        ChartPlaceholderView()
                            .padding(.horizontal)
                        
                        // Category Breakdown
                        CategoryBreakdownView()
                            .padding(.horizontal)
                    }
                    .padding(.top)
                    .padding(.bottom, 100) // Space for tab bar
                }
            }
            .navigationTitle("Reports")
            .navigationBarTitleDisplayMode(.large)
        }
    }
}

struct SummaryCardView: View {
    let title: String
    let amount: String
    let change: String
    let color: Color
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
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.subheadline)
                .foregroundColor(secondaryTextColor)
            
            Text(amount)
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(primaryTextColor)
            
            HStack(spacing: 4) {
                Image(systemName: "arrow.up.right")
                    .font(.caption2)
                Text(change)
                    .font(.caption)
            }
            .foregroundColor(color)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background {
            RoundedRectangle(cornerRadius: 16)
                .fill(cardBackground)
        }
    }
}

struct ChartPlaceholderView: View {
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
        colorScheme == .dark ? Color(white: 0.5) : Color(white: 0.3)
    }
    
    var body: some View {
        VStack(spacing: 16) {
            Text("Spending Overview")
                .font(.headline)
                .foregroundColor(primaryTextColor)
                .frame(maxWidth: .infinity, alignment: .leading)
            
            RoundedRectangle(cornerRadius: 16)
                .fill(cardBackground)
                .frame(height: 250)
                .overlay {
                    VStack {
                        Image(systemName: "chart.bar.fill")
                            .font(.system(size: 50))
                            .foregroundColor(iconColor)
                        Text("Chart will appear here")
                            .font(.subheadline)
                            .foregroundColor(secondaryTextColor)
                            .padding(.top, 8)
                    }
                }
        }
    }
}

struct CategoryBreakdownView: View {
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
        colorScheme == .dark ? Color(white: 0.5) : Color(white: 0.3)
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Category Breakdown")
                .font(.headline)
                .foregroundColor(primaryTextColor)
            
            RoundedRectangle(cornerRadius: 16)
                .fill(cardBackground)
                .frame(height: 200)
                .overlay {
                    VStack {
                        Image(systemName: "chart.pie.fill")
                            .font(.system(size: 40))
                            .foregroundColor(iconColor)
                        Text("No data available")
                            .font(.subheadline)
                            .foregroundColor(secondaryTextColor)
                            .padding(.top, 8)
                    }
                }
        }
    }
}

#Preview {
    ReportsView()
}


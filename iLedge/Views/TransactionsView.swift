//
//  TransactionsView.swift
//  iLedge
//
//  Created by Wentao Wang on 2025-11-21.
//

import SwiftUI

struct TransactionsView: View {
    @Environment(\.colorScheme) var colorScheme
    
    var backgroundColor: Color {
        colorScheme == .dark ? Color(red: 0.05, green: 0.05, blue: 0.05) : Color(red: 0.95, green: 0.95, blue: 0.95)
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
        NavigationStack {
            ZStack {
                backgroundColor
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 0) {
                        // Empty state
                        VStack(spacing: 16) {
                            Image(systemName: "list.bullet.rectangle")
                                .font(.system(size: 60))
                                .foregroundColor(iconColor)
                            
                            Text("No Assets")
                                .font(.title2)
                                .fontWeight(.semibold)
                                .foregroundColor(primaryTextColor)
                            
                            Text("Start tracking your assets and expenses")
                                .font(.subheadline)
                                .foregroundColor(secondaryTextColor)
                                .multilineTextAlignment(.center)
                            
                            Button(action: {}) {
                                Label("Add Asset", systemImage: "plus.circle.fill")
                                    .font(.headline)
                                    .foregroundColor(.black)
                                    .padding(.horizontal, 24)
                                    .padding(.vertical, 12)
                                    .background {
                                        RoundedRectangle(cornerRadius: 12)
                                            .fill(Color(red: 0.4, green: 0.9, blue: 0.5))
                                    }
                            }
                            .padding(.top, 8)
                        }
                        .padding(.top, 100)
                        .padding(.horizontal)
                    }
                    .padding(.bottom, 100) // Space for tab bar
                }
            }
            .navigationTitle("Assets")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {}) {
                        Image(systemName: "plus.circle.fill")
                            .font(.title3)
                            .foregroundColor(Color(red: 0.4, green: 0.9, blue: 0.5))
                    }
                }
            }
        }
    }
}

#Preview {
    TransactionsView()
}


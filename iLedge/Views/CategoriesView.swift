//
//  CategoriesView.swift
//  iLedge
//
//  Created by Wentao Wang on 2025-11-21.
//

import SwiftUI

struct CategoriesView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                // Dark background matching WISE style
                Color(red: 0.05, green: 0.05, blue: 0.05)
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 16) {
                        // Expense Categories
                        CategorySectionView(
                            title: "Expense Categories",
                            categories: [
                                CategoryItem(name: "Food & Dining", icon: "fork.knife", color: Color(red: 0.4, green: 0.9, blue: 0.5)),
                                CategoryItem(name: "Transportation", icon: "car.fill", color: Color(red: 0.4, green: 0.9, blue: 0.5)),
                                CategoryItem(name: "Shopping", icon: "bag.fill", color: Color(red: 0.4, green: 0.9, blue: 0.5)),
                                CategoryItem(name: "Bills & Utilities", icon: "bolt.fill", color: Color(red: 0.4, green: 0.9, blue: 0.5)),
                                CategoryItem(name: "Entertainment", icon: "tv.fill", color: Color(red: 0.4, green: 0.9, blue: 0.5)),
                                CategoryItem(name: "Healthcare", icon: "cross.case.fill", color: Color(red: 0.4, green: 0.9, blue: 0.5)),
                            ]
                        )
                        
                        // Income Categories
                        CategorySectionView(
                            title: "Income Categories",
                            categories: [
                                CategoryItem(name: "Salary", icon: "dollarsign.circle.fill", color: Color(red: 0.4, green: 0.9, blue: 0.5)),
                                CategoryItem(name: "Freelance", icon: "briefcase.fill", color: Color(red: 0.4, green: 0.9, blue: 0.5)),
                                CategoryItem(name: "Investment", icon: "chart.line.uptrend.xyaxis", color: Color(red: 0.4, green: 0.9, blue: 0.5)),
                            ]
                        )
                    }
                    .padding()
                    .padding(.bottom, 100) // Space for tab bar
                }
            }
            .navigationTitle("Categories")
            .navigationBarTitleDisplayMode(.large)
            .toolbarColorScheme(.dark, for: .navigationBar)
            .toolbarBackground(Color(red: 0.05, green: 0.05, blue: 0.05), for: .navigationBar)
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

struct CategorySectionView: View {
    let title: String
    let categories: [CategoryItem]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(.headline)
                .foregroundColor(.white)
                .padding(.horizontal, 4)
            
            LazyVGrid(columns: [
                GridItem(.flexible()),
                GridItem(.flexible())
            ], spacing: 12) {
                ForEach(categories) { category in
                    CategoryCardView(category: category)
                }
            }
        }
    }
}

struct CategoryItem: Identifiable {
    let id = UUID()
    let name: String
    let icon: String
    let color: Color
}

struct CategoryCardView: View {
    let category: CategoryItem
    
    var body: some View {
        Button(action: {}) {
            VStack(spacing: 12) {
                Image(systemName: category.icon)
                    .font(.system(size: 32))
                    .foregroundColor(category.color)
                
                Text(category.name)
                    .font(.subheadline)
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)
                    .lineLimit(2)
                
                Text("$0.00")
                    .font(.caption)
                    .foregroundColor(Color(white: 0.6))
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 20)
            .background {
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color(red: 0.12, green: 0.12, blue: 0.12))
            }
        }
    }
}

#Preview {
    CategoriesView()
}


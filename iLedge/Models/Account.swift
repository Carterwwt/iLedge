//
//  Account.swift
//  iLedge
//
//  Created by Wentao Wang on 2025-11-21.
//

import Foundation
import SwiftData

@Model
final class Account {
    var id: UUID
    var name: String
    var currency: String // e.g., "USD", "CNY", "EUR"
    var balance: Decimal
    var accountType: AccountType
    var createdAt: Date
    var updatedAt: Date
    var isArchived: Bool
    
    // Relationship: One account can have many expenses
    @Relationship(deleteRule: .nullify, inverse: \Expense.account)
    var expenses: [Expense]?
    
    init(
        name: String,
        currency: String = "USD",
        balance: Decimal = 0,
        accountType: AccountType = .checking,
        createdAt: Date = Date(),
        updatedAt: Date = Date(),
        isArchived: Bool = false
    ) {
        self.id = UUID()
        self.name = name
        self.currency = currency
        self.balance = balance
        self.accountType = accountType
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.isArchived = isArchived
    }
    
    // Computed property for display
    var displayBalance: String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencyCode = currency
        return formatter.string(from: balance as NSDecimalNumber) ?? "\(currency) \(balance)"
    }
}

enum AccountType: String, Codable, CaseIterable {
    case checking = "Checking"
    case savings = "Savings"
    case credit = "Credit Card"
    case investment = "Investment"
    case cash = "Cash"
    case other = "Other"
    
    var icon: String {
        switch self {
        case .checking:
            return "building.columns.fill"
        case .savings:
            return "banknote.fill"
        case .credit:
            return "creditcard.fill"
        case .investment:
            return "chart.line.uptrend.xyaxis"
        case .cash:
            return "dollarsign.circle.fill"
        case .other:
            return "folder.fill"
        }
    }
}


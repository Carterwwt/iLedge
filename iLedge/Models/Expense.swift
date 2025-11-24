//
//  Expense.swift
//  iLedge
//
//  Created by Wentao Wang on 2025-11-21.
//

import Foundation
import SwiftData

@Model
final class Expense {
    var id: UUID
    var amount: Decimal
    var currency: String
    var date: Date
    var category: ExpenseCategory
    var notes: String
    var createdAt: Date
    var updatedAt: Date
    
    // Relationship: Expense belongs to an Account
    var account: Account?
    
    // Optional: For future features like tags, attachments, etc.
    var tags: [String]
    var isRecurring: Bool
    var recurringPattern: RecurringPattern?
    
    init(
        amount: Decimal,
        currency: String,
        date: Date = Date(),
        category: ExpenseCategory,
        notes: String = "",
        account: Account? = nil,
        tags: [String] = [],
        isRecurring: Bool = false,
        recurringPattern: RecurringPattern? = nil,
        createdAt: Date = Date(),
        updatedAt: Date = Date()
    ) {
        self.id = UUID()
        self.amount = amount
        self.currency = currency
        self.date = date
        self.category = category
        self.notes = notes
        self.account = account
        self.tags = tags
        self.isRecurring = isRecurring
        self.recurringPattern = recurringPattern
        self.createdAt = createdAt
        self.updatedAt = updatedAt
    }
    
    // Computed property for display
    var displayAmount: String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencyCode = currency
        return formatter.string(from: amount as NSDecimalNumber) ?? "\(currency) \(amount)"
    }
    
    // Helper to update account balance when expense is added/modified/deleted
    func updateAccountBalance(operation: BalanceOperation) {
        guard let account = account else { return }
        
        switch operation {
        case .add:
            account.balance -= amount // Expense reduces balance
        case .subtract:
            account.balance += amount // Removing expense restores balance
        case .update(let oldAmount):
            account.balance += oldAmount - amount // Adjust by difference
        }
        account.updatedAt = Date()
    }
}

enum ExpenseCategory: String, Codable, CaseIterable {
    case food = "Food & Dining"
    case transportation = "Transportation"
    case shopping = "Shopping"
    case entertainment = "Entertainment"
    case bills = "Bills & Utilities"
    case healthcare = "Healthcare"
    case education = "Education"
    case travel = "Travel"
    case gifts = "Gifts & Donations"
    case personal = "Personal Care"
    case housing = "Housing"
    case income = "Income"
    case other = "Other"
    
    var icon: String {
        switch self {
        case .food:
            return "fork.knife"
        case .transportation:
            return "car.fill"
        case .shopping:
            return "bag.fill"
        case .entertainment:
            return "tv.fill"
        case .bills:
            return "doc.text.fill"
        case .healthcare:
            return "cross.case.fill"
        case .education:
            return "book.fill"
        case .travel:
            return "airplane"
        case .gifts:
            return "gift.fill"
        case .personal:
            return "person.fill"
        case .housing:
            return "house.fill"
        case .income:
            return "arrow.down.circle.fill"
        case .other:
            return "ellipsis.circle.fill"
        }
    }
    
    var color: String {
        switch self {
        case .food:
            return "orange"
        case .transportation:
            return "blue"
        case .shopping:
            return "pink"
        case .entertainment:
            return "purple"
        case .bills:
            return "red"
        case .healthcare:
            return "green"
        case .education:
            return "indigo"
        case .travel:
            return "cyan"
        case .gifts:
            return "yellow"
        case .personal:
            return "teal"
        case .housing:
            return "brown"
        case .income:
            return "mint"
        case .other:
            return "gray"
        }
    }
}

enum RecurringPattern: String, Codable {
    case daily = "Daily"
    case weekly = "Weekly"
    case monthly = "Monthly"
    case yearly = "Yearly"
    case custom = "Custom"
}

enum BalanceOperation {
    case add
    case subtract
    case update(oldAmount: Decimal)
}


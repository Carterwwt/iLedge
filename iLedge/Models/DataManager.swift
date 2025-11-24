//
//  DataManager.swift
//  iLedge
//
//  Created by Wentao Wang on 2025-11-21.
//

import Foundation
import SwiftData

/// DataManager provides a centralized interface for data operations
/// Designed to be flexible for future iCloud sync implementation
class DataManager {
    static let shared = DataManager()

    private init() {}

    // MARK: - Account Operations

    func createAccount(
        name: String,
        currency: String,
        balance: Decimal = 0,
        accountType: AccountType,
        context: ModelContext
    ) -> Account {
        let account = Account(
            name: name,
            currency: currency,
            balance: balance,
            accountType: accountType
        )
        context.insert(account)
        return account
    }

    func fetchAccounts(context: ModelContext, includeArchived: Bool = false)
        -> [Account]
    {
        let descriptor = FetchDescriptor<Account>(
            predicate: includeArchived ? nil : #Predicate { !$0.isArchived },
            sortBy: [SortDescriptor(\.createdAt, order: .reverse)]
        )

        do {
            return try context.fetch(descriptor)
        } catch {
            print("Error fetching accounts: \(error)")
            return []
        }
    }

    func deleteAccount(_ account: Account, context: ModelContext) {
        context.delete(account)
    }

    func archiveAccount(_ account: Account) {
        account.isArchived = true
        account.updatedAt = Date()
    }

    // MARK: - Expense Operations

    func createExpense(
        amount: Decimal,
        currency: String,
        date: Date,
        category: ExpenseCategory,
        notes: String = "",
        account: Account?,
        context: ModelContext
    ) -> Expense {
        let expense = Expense(
            amount: amount,
            currency: currency,
            date: date,
            category: category,
            notes: notes,
            account: account
        )

        // Update account balance
        expense.updateAccountBalance(operation: .add)

        context.insert(expense)
        return expense
    }

    func fetchExpenses(
        context: ModelContext,
        account: Account? = nil,
        category: ExpenseCategory? = nil,
        startDate: Date? = nil,
        endDate: Date? = nil
    ) -> [Expense] {
        var predicate: Predicate<Expense>?

        // Build combined predicate using persistentModelID for account comparison
        if let account = account, let category = category,
            let startDate = startDate, let endDate = endDate
        {
            let accountID = account.persistentModelID
            predicate = #Predicate<Expense> { expense in
                expense.account?.persistentModelID == accountID
                    && expense.category == category
                    && expense.date >= startDate
                    && expense.date <= endDate
            }
        } else if let account = account, let category = category {
            let accountID = account.persistentModelID
            predicate = #Predicate<Expense> { expense in
                expense.account?.persistentModelID == accountID
                    && expense.category == category
            }
        } else if let account = account, let startDate = startDate,
            let endDate = endDate
        {
            let accountID = account.persistentModelID
            predicate = #Predicate<Expense> { expense in
                expense.account?.persistentModelID == accountID
                    && expense.date >= startDate
                    && expense.date <= endDate
            }
        } else if let category = category, let startDate = startDate,
            let endDate = endDate
        {
            predicate = #Predicate<Expense> { expense in
                expense.category == category
                    && expense.date >= startDate
                    && expense.date <= endDate
            }
        } else if let account = account {
            let accountID = account.persistentModelID
            predicate = #Predicate<Expense> { expense in
                expense.account?.persistentModelID == accountID
            }
        } else if let category = category {
            predicate = #Predicate<Expense> { expense in
                expense.category == category
            }
        } else if let startDate = startDate, let endDate = endDate {
            predicate = #Predicate<Expense> { expense in
                expense.date >= startDate && expense.date <= endDate
            }
        } else if let startDate = startDate {
            predicate = #Predicate<Expense> { expense in
                expense.date >= startDate
            }
        } else if let endDate = endDate {
            predicate = #Predicate<Expense> { expense in
                expense.date <= endDate
            }
        }

        let descriptor = FetchDescriptor<Expense>(
            predicate: predicate,
            sortBy: [SortDescriptor(\.date, order: .reverse)]
        )

        do {
            return try context.fetch(descriptor)
        } catch {
            print("Error fetching expenses: \(error)")
            return []
        }
    }

    func deleteExpense(_ expense: Expense, context: ModelContext) {
        // Restore account balance before deleting
        expense.updateAccountBalance(operation: .subtract)
        context.delete(expense)
    }

    func updateExpense(
        _ expense: Expense,
        amount: Decimal? = nil,
        date: Date? = nil,
        category: ExpenseCategory? = nil,
        notes: String? = nil,
        account: Account? = nil
    ) {
        let oldAmount = expense.amount

        if let amount = amount {
            expense.amount = amount
        }
        if let date = date {
            expense.date = date
        }
        if let category = category {
            expense.category = category
        }
        if let notes = notes {
            expense.notes = notes
        }
        if let account = account {
            expense.account = account
        }

        expense.updatedAt = Date()

        // Update account balance if amount changed
        if let amount = amount, amount != oldAmount {
            expense.updateAccountBalance(
                operation: .update(oldAmount: oldAmount)
            )
        }
    }

    // MARK: - Statistics

    func getTotalExpenses(
        context: ModelContext,
        account: Account? = nil,
        startDate: Date? = nil,
        endDate: Date? = nil
    ) -> Decimal {
        let expenses = fetchExpenses(
            context: context,
            account: account,
            startDate: startDate,
            endDate: endDate
        )
        return expenses.reduce(0) { $0 + $1.amount }
    }

    func getExpensesByCategory(
        context: ModelContext,
        startDate: Date? = nil,
        endDate: Date? = nil
    ) -> [ExpenseCategory: Decimal] {
        let expenses = fetchExpenses(
            context: context,
            startDate: startDate,
            endDate: endDate
        )

        var categoryTotals: [ExpenseCategory: Decimal] = [:]
        for expense in expenses {
            categoryTotals[expense.category, default: 0] += expense.amount
        }

        return categoryTotals
    }
}

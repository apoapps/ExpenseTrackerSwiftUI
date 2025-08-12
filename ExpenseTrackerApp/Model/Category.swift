//
//  Category.swift
//  ExpenseTrackerApp
//
//  Created by Alejandro Apodaca Cordova on 11/08/25.
//

import SwiftUI
import SwiftData

@Model
class Category {
    var categoryName: String
    /// Category Expenses
    @Relationship(deleteRule: .cascade, inverse: \Expense.category)
    var expenses: [Expense]?
    
    
    init(categoryName: String) {
        self.categoryName = categoryName
    }
}

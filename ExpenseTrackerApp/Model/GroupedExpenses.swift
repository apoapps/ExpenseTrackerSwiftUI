//
//  GroupedExpenses.swift
//  ExpenseTrackerApp
//
//  Created by Alejandro Apodaca Cordova on 11/08/25.
//

import SwiftUI

struct GroupedExpenses: Identifiable {
    var id: UUID = .init()
    var date: Date
    var expenses: [Expense]
}


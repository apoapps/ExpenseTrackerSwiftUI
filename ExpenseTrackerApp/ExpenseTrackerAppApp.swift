//
//  ExpenseTrackerAppApp.swift
//  ExpenseTrackerApp
//
//  Created by Alejandro Apodaca Cordova on 11/08/25.
//

import SwiftUI

@main
struct ExpenseTrackerAppApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        ///Setting un the container
        .modelContainer(for: [Expense.self, Category.self])
    }
}

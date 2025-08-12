//
//  ContentView.swift
//  ExpenseTrackerApp
//
//  Created by Alejandro Apodaca Cordova on 11/08/25.
//

import SwiftUI
import SwiftData


struct ContentView: View {
    
    @State private var currentTab: String = "Expenses"
    var body: some View {
        TabView(selection: $currentTab){
            ExpensesView()
                .tag( "Expenses" )
                .tabItem{
                    Image(systemName: "creditcard.fill")
                    Text("Expenses")
                }
            CategoriesView()
                .tag( "Categories" )
                .tabItem{
                    Image(systemName: "list.clipboard.fill")
                    Text("Categories")
                }
        }
    }
}

#Preview {
    ContentView()
}

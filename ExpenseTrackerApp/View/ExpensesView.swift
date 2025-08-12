//
//  ExpensesView.swift
//  ExpenseTrackerApp
//
//  Created by Alejandro Apodaca Cordova on 11/08/25.
//

import SwiftUI
import SwiftData

struct ExpensesView: View {
    /// Grouped Expenses Properties
    @Query(sort: [SortDescriptor(\Expense.date, order: .reverse)], animation: .snappy) private var allExpenses: [Expense]
    ///Grouped expenses
    @State private var groupedExpenses: [GroupedExpenses] = []
    @State private var isAddingNewExpense: Bool = false
    var body: some View {
        NavigationStack{
            List{
                ForEach(groupedExpenses){
                    group in
                    Section(group.groupTitle){
                        ForEach(group.expenses){
                            expense in
                                //Card view
                            ExpenseCardView(expense: expense)
                            
                        }
                    }
                }
            }
            .navigationTitle(Text("Expenses"))
            .overlay(content:{
                if allExpenses.isEmpty || groupedExpenses.isEmpty{
                    ContentUnavailableView{
                        Label("No expenses found", systemImage: "tray.fill")
                    }
                }
            })
            ///new category add button
            .toolbar{
                ToolbarItem(placement: .topBarTrailing){
                    Button(){
                        isAddingNewExpense.toggle()
                    }label:{
                        Image(systemName: "plus.circle.fill")
                            .font(.title3)
                    }
                }
            }
        }
        .onChange(of: allExpenses, initial: true){ oldValue, newValue in
            if groupedExpenses.isEmpty{
                createGroupedExpenses(newValue)
            }
        }
        .sheet(isPresented: $isAddingNewExpense){
            AddExpenseView()
        }
    }
    
    
    
    /// Creating Grouped Expenses (Grouping By Date)
    func createGroupedExpenses(_ expenses: [Expense]){
        Task.detached(priority: .high) {
            let groupedDict = Dictionary(grouping: expenses){ expense in
                let dateComponents = Calendar.current.dateComponents([.day,.month,.year],from: expense.date)
                return dateComponents
                
            }
            /// Sorting Dictionary in Descending Order
            let sortedDict = groupedDict.sorted {
                let calendar = Calendar.current
                let date1 = calendar.date(from: $0.key) ?? .init()
                let date2 = calendar.date(from: $1.key) ?? .init()
                return calendar.compare(date1, to: date2, toGranularity: .day) == .orderedDescending
            }
            
            /// Adding to the Grouped Expenses Array
            /// UI Must be Updated on main thread
            await MainActor.run{
                groupedExpenses = sortedDict.compactMap(
                    {
                        dict in
                        let date = Calendar.current.date(from: dict.key) ?? .init()
                        return .init(date: date, expenses: dict.value)
                    }
                )
            }
            
        }
        
    }
}

//#Preview {
//    ExpensesView()
//}

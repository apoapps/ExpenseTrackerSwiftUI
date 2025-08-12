//
//  ExpenseCardView.swift
//  ExpenseTrackerApp
//
//  Created by Alejandro Apodaca Cordova on 11/08/25.
//

import SwiftUI

struct ExpenseCardView: View {
    @Bindable var expense: Expense
    
    var body: some View {
        HStack{
            VStack(alignment: .leading){
                Text(expense.title)
                Text(expense.subTitle)
                    .font(.caption)
                    .foregroundStyle(.gray)
                
            }
            .lineLimit(1)
            Spacer(minLength: 5)
            ///Currency string
            Text(expense.currencyString)
                .font(.title3.bold())
        }
    }
}
//
//#Preview {
//    //mock expense
//    var expense: Expense = Expense( title:"",subTitle: "",amount: 0.0,date: Date.now, )
//    ExpenseCardView(expense: expense)
//}

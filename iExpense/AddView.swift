//
//  AddView.swift
//  iExpense
//
//  Created by Subhajit Sarkar on 25/10/25.
//

import SwiftUI

struct AddView: View {
    
    @Environment(\.dismiss) var dismiss
    
    @State private var name = ""
    @State private var type = "Personal"
    @State private var amount = 0.0
    
    var expenses: Expenses
    
    var currencyCode: String {
        Locale.current.currency?.identifier ?? "INR"
    }
    
    let types = ["Personal", "Business"]
    
    private var isFormValid: Bool {
        let trimmed = name.trimmingCharacters(in: .whitespaces)
        return !trimmed.isEmpty && amount > 0
    }
    
    func saveExpense() {
        let trimmedName = name.trimmingCharacters(in: .whitespaces)
        guard !trimmedName.isEmpty, amount > 0 else { return }
        
        let item = ExpenseItem(name: trimmedName, type: type, amount: amount)
        expenses.add(item)
        dismiss()
    }
    
    var body: some View {
        NavigationStack {
            Form {
                TextField("Name", text: $name)
                
                Picker("Type", selection: $type) {
                    ForEach(types, id: \.self) {
                        Text($0)
                    }
                }
                .pickerStyle(.menu)
                
                TextField("Amount", value: $amount, format: .currency(code: currencyCode))
                    .keyboardType(.decimalPad)
            }
            .navigationTitle("Add new expense")
            .toolbar {
                Button("Save", systemImage: "checkmark.circle") {
                    saveExpense()
                }
                .disabled(!isFormValid)
            }
        }
    }
}

#Preview {
    AddView(expenses: Expenses())
}

//
//  ContentView.swift
//  iExpense
//
//  Created by Subhajit Sarkar on 24/10/25.
//

import SwiftUI

struct ExpenseItem: Identifiable, Codable {
    var id = UUID()
    let name: String
    let type: String
    let amount: Double
}

@Observable
class Expenses {
    var items = [ExpenseItem]() {
        didSet {
            if let encoded = try? JSONEncoder().encode(items) {
                UserDefaults.standard.set(encoded, forKey: "Items")
            }
        }
    }
    
    init() {
        if let savedItems = UserDefaults.standard.data(forKey: "Items") {
            if let decodedItems = try? JSONDecoder().decode([ExpenseItem].self, from: savedItems) {
                items = decodedItems
                return
            }
        }
        items = []
    }
    
    func add(_ item: ExpenseItem) {
        items.insert(item, at: 0)
    }
}

enum ExpenseFilter: String, CaseIterable {
    case all = "All"
    case personal = "Personal"
    case business = "Business"
}

struct ContentView: View {
    
    @State private var expenses = Expenses()
    @State private var showingAddExpense = false
    @State private var selectedFilter: ExpenseFilter = .all
    
    var currencyCode: String {
        Locale.current.currency?.identifier ?? "INR"
    }
    
    var filteredExpenses: [ExpenseItem] {
        switch selectedFilter {
        case .all:
            return expenses.items
        case .personal:
            return expenses.items.filter { $0.type == "Personal" }
        case .business:
            return expenses.items.filter { $0.type == "Business" }
        }
    }
    
    var totalAmount: Double {
        filteredExpenses.reduce(0) { $0 + $1.amount }
    }
    
    func removeItems(at offsets: IndexSet) {
        let itemsToRemove = offsets.map { filteredExpenses[$0].id }
        expenses.items.removeAll { itemsToRemove.contains($0.id) }
    }
    
    @ViewBuilder
    func amountView(for amount: Double) -> some View {
        Text(amount, format: .currency(code: currencyCode))
            .font(.headline)
            .fontWeight(.bold)
            .foregroundStyle(
                amount < 10 ? .green :
                    amount < 100 ? .orange : .red
            )
            .padding(6)
    }
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                VStack(alignment: .leading, spacing: 10) {
                    Text("iExpense")
                        .font(.largeTitle.bold())
                        .padding(.horizontal)
                    
                    Picker("Filter", selection: $selectedFilter) {
                        ForEach(ExpenseFilter.allCases, id: \.self) { filter in
                            Text(filter.rawValue).tag(filter)
                        }
                    }
                    .pickerStyle(.segmented)
                    .padding(.horizontal)
                    
                    VStack(spacing: 2) {
                        Text("Total Expense")
                            .font(.subheadline.bold())
                            .foregroundStyle(.gray)
                        Text(totalAmount, format: .currency(code: currencyCode))
                            .font(.title2.bold())
                            .foregroundStyle(.blue)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.bottom, 6)
                }
                .background(.ultraThinMaterial)
                .zIndex(1)
                
                List {
                    ForEach(filteredExpenses) { item in
                        expenseRow(for: item)
                    }
                    .onDelete(perform: removeItems)
                }
            }
            .toolbar {
                Button("Add Expense", systemImage: "plus") {
                    showingAddExpense = true
                }
            }
            .sheet(isPresented: $showingAddExpense, onDismiss: {
                selectedFilter = .all
            }) {
                AddView(expenses: expenses)
            }
        }
    }
    
    @ViewBuilder
    func expenseRow(for item: ExpenseItem) -> some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(item.name)
                    .font(.headline)
                Text(item.type)
                    .font(.footnote)
                    .foregroundStyle(.gray)
            }
            
            Spacer()
            amountView(for: item.amount)
        }
        .padding(.vertical, 6)
    }
}

#Preview {
    ContentView()
}

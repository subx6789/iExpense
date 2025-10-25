# iExpense

## 💡 Overview

iExpense is a personal finance tracker built with SwiftUI, designed to help users manage personal and business expenses efficiently. It allows you to add, filter, and view expenses with real-time total tracking — all wrapped in a minimal, Apple-like UI.

This project is part of the 100 Days of SwiftUI learning challenge.

## ✨ Features

- **Add New Expenses:** Users can add expenses categorized as Personal or Business.
- **Persistent Storage:** Data is automatically saved locally using UserDefaults.
- **Filter System:** Quickly toggle between All, Personal, and Business expenses.
- **Dynamic Total Calculation:** Updates total expenses based on current filter.
- **Sorted by Recent:** Newest expenses always appear at the top.
- **Clean iOS-native UI:** Uses Apple’s native design system for a premium look.

## 🧩 Tech Stack

- **Language:** Swift 6+
- **Framework:** SwiftUI 6+
- **Platform:** iOS 26+

## ⚙️ How It Works

- Expenses are stored in an observable Expenses class and encoded with JSONEncoder.
- When a new expense is added, it’s inserted at the top of the list and instantly saved to UserDefaults.
- The main view recalculates total expenses dynamically based on the selected filter segment.

## 🚀 Getting Started

- Clone this repository:
  ```
   git clone https://github.com/subx6789/iExpense.git
  ```
- Open iExpense.xcodeproj or iExpense.xcodeworkspace in Xcode.
- Run the app on an iPhone simulator or physical device.

## 🏁 Status

- ✅ Completed as part of the 100 Days of SwiftUI challenge
- 🎯 Focus: Data persistence, form validation, and dynamic UI updates

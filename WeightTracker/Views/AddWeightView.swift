//
//  AddWeightView.swift
//  WeightTracker
//
//

import SwiftUI

struct AddWeightView: View {
    @Environment(\.dismiss) var dismiss
    @ObservedObject var viewModel: WeightViewModel
    @State private var weight: String = ""
    @State private var date: Date = Date()

    var body: some View {
        NavigationView {
            Form {
                TextField("体重 (kg)", text: $weight)
                    .keyboardType(.decimalPad)
                DatePicker("日付", selection: $date, displayedComponents: .date)
            }
            .navigationTitle("体重追加")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("保存") {
                        if let w = Double(weight) {
                            viewModel.addEntry(weight: w, date: date)
                            dismiss()
                        }
                    }
                }
                ToolbarItem(placement: .cancellationAction) {
                    Button("キャンセル") {
                        dismiss()
                    }
                }
            }
        }
    }
}

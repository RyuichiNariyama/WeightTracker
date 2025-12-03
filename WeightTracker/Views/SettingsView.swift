//
//  SettingsView.swift
//  WeightTracker
//
//

import SwiftUI

struct SettingsView: View {
    @ObservedObject var viewModel: WeightViewModel
    @Environment(\.dismiss) var dismiss
    @State private var newTarget: String = ""

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("目標体重設定")) {
                    TextField("目標体重 (kg)", text: $newTarget)
                        .keyboardType(.decimalPad)
                    Button("保存") {
                        if let w = Double(newTarget) {
                            viewModel.targetWeight = w
                            dismiss()
                        }
                    }
                }
            }
            .navigationTitle("設定")
            .onAppear {
                newTarget = String(format: "%.1f", viewModel.targetWeight)
            }
        }
    }
}

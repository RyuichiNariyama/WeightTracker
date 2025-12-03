//
//  WeightListView.swift
//  WeightTracker
//
//

import SwiftUI
import Charts

struct WeightListView: View {
    @StateObject var viewModel = WeightViewModel()
    @State private var showingAdd = false
    @State private var showingSettings = false
    
    var body: some View {
        NavigationView {
            VStack {
                // --- グラフ表示 ---
                if !viewModel.entries.isEmpty {
                    let allWeights = viewModel.entries.map { $0.weight } + [viewModel.targetWeight]
                    let minWeight = (allWeights.min() ?? 50) - 2
                    let maxWeight = (allWeights.max() ?? 80) + 2
                    
                    Chart {
                        // 体重ライン
                        ForEach(viewModel.entries) { entry in
                            LineMark(
                                x: .value("Date", entry.date),
                                y: .value("Weight", entry.weight)
                            )
                            PointMark(
                                x: .value("Date", entry.date),
                                y: .value("Weight", entry.weight)
                            )
                        }

                        // 目標体重ライン
                        RuleMark(y: .value("Target", viewModel.targetWeight))
                            .lineStyle(StrokeStyle(lineWidth: 1, dash: [5]))
                            .foregroundStyle(Color.red)
                            .annotation(position: .top, alignment: .leading) {
                                Text("目標: \(viewModel.targetWeight, specifier: "%.1f")kg")
                                    .font(.caption)
                                    .foregroundColor(.red)
                            }
                    }
                    .chartYScale(domain: minWeight...maxWeight)
                    .frame(height: 220)
                    .padding()
                }

                // --- 変化率表示 ---
                if viewModel.entries.count > 1 {
                    VStack(alignment: .leading) {
                        Text("前回比の変化率")
                            .font(.headline)
                        ForEach(Array(viewModel.changeRates().enumerated()), id: \.offset) { index, rate in
                            let date = viewModel.entries[index + 1].date
                            Text("\(date, style: .date): \(rate >= 0 ? "+" : "")\(rate, specifier: "%.2f")%")
                                .font(.caption)
                        }
                    }
                    .padding(.horizontal)
                }

                // --- 一覧 ---
                List {
                    ForEach(viewModel.entries) { entry in
                        HStack {
                            Text(entry.date, style: .date)
                            Spacer()
                            Text(String(format: "%.1f kg", entry.weight))
                            Spacer()
                            let diff = entry.weight - viewModel.targetWeight
                            let isOver = diff > 0
                            let isUnder = diff < 0
                            // 差分表示（色付き）
                            HStack(spacing: 4) {
                                Text(String(format: "%+.1f", diff)) // +1.2 / -0.8 のように表示
                                    .foregroundColor(isOver ? .red : (isUnder ? .blue : .primary))

                                if isUnder {
                                    Image(systemName: "checkmark.seal.fill")
                                        .foregroundColor(.blue)
                                }
                            }.frame(width: 80, alignment: .trailing)
                        }
                    }
                    .onDelete(perform: viewModel.deleteEntry)
                }
            }
            .navigationTitle("体重記録")
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(action: { showingSettings = true }) {
                        Image(systemName: "gearshape")
                    }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { showingAdd = true }) {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingSettings) {
                SettingsView(viewModel: viewModel)
            }
            .sheet(isPresented: $showingAdd) {
                AddWeightView(viewModel: viewModel)
            }
        }
    }
}

//
//  WeightViewModel.swift
//  WeightTracker
//
//

import Foundation
import Combine

class WeightViewModel: ObservableObject {
    @Published var entries: [WeightEntry] = [] {
        didSet {
            save()
        }
    }

    @Published var targetWeight: Double {
        didSet {
            UserDefaults.standard.set(targetWeight, forKey: targetWeightKey)
        }
    }

    private let storageKey = "weightEntries"
    private let targetWeightKey = "targetWeight"

    init() {
        let loadedTarget = UserDefaults.standard.double(forKey: targetWeightKey)
        self.targetWeight = loadedTarget == 0 ? 65 : loadedTarget

        load()
        sortEntries()
    }

    private func sortEntries() {
        entries = entries.compactMap { $0 }.sorted { $0.date < $1.date } // 昇順
    }

    func addEntry(weight: Double, date: Date = Date()) {
        entries.append(WeightEntry(date: date, weight: weight))
        sortEntries()
    }

    func deleteEntry(at offsets: IndexSet) {
        entries.remove(atOffsets: offsets)
        sortEntries()
    }

    private func save() {
        if let data = try? JSONEncoder().encode(entries) {
            UserDefaults.standard.set(data, forKey: storageKey)
        }
    }

    private func load() {
        if let data = UserDefaults.standard.data(forKey: storageKey),
           let decoded = try? JSONDecoder().decode([WeightEntry].self, from: data) {
            self.entries = decoded
            // didSet を確実に発火させる
            DispatchQueue.main.async {
                self.entries = self.entries
            }
        }
    }

    func changeRates() -> [Double] {
        guard entries.count > 1 else { return [] }
        return (1..<entries.count).map { i in
            let prev = entries[i-1].weight
            let current = entries[i].weight
            return ((current - prev) / prev) * 100
        }
    }
}

//
//  WeightEntry.swift
//  WeightTracker
//
//
import Foundation

struct WeightEntry: Identifiable, Codable {
    var id = UUID()
    var date: Date
    var weight: Double
}

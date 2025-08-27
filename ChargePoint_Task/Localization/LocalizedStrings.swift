//
//  LocalizedStrings.swift
//  ChargePoint_Task
//
//  Created by Sheetal Jha on 27/08/25.
//

import Foundation

enum LocalizedStrings {
    // MARK: - Navigation & App
    static let appTitle = "Fleet Scheduler"
    static let detailScheduleTitle = "Schedule Details"
    
    // MARK: - UI Sections
    static let algorithmSection = "Algorithm"
    static let timeWindowSection = "Time Window"
    static let trucksInputsSection = "Trucks (Inputs)"
    static let chargersInputsSection = "Chargers (Inputs)"
    static let summarySection = "Summary"
    static let perChargerScheduleSection = "Per-Charger Schedule"
    
    // MARK: - Algorithm Names
    static let greedyAlgorithm = "Shortest Time First"
    static let maxEnergyAlgorithm = "Max Energy First"
    static let dynamicProgrammingAlgorithm = "Optimal (DP)"
    
    // MARK: - Controls & Actions
    static let hoursLimit = "Hours limit"
    static let computeSchedule = "Compute Schedule"
    
    // MARK: - Data Labels
    static let capacity = "Capacity"
    static let current = "Current"
    static let rate = "Rate"
    static let start = "Start"
    static let end = "End"
    static let duration = "Duration"
    
    // MARK: - Units
    static let hoursUnit = "h"
    static let kwhUnit = "kWh"
    static let kwUnit = "kW"
    static let percentUnit = "%"
    
    // MARK: - Summary Labels
    static let fullyCharged = "Fully charged"
    static let algorithmUsed = "Algorithm"
    static let unscheduled = "Unscheduled"
    
    // MARK: - Accessibility
    static func truckAccessibilityLabel(id: String, capacity: Int, currentPercent: Int) -> String {
        return "Truck \(id), capacity \(capacity) kilowatt-hours, current charge \(currentPercent) percent"
    }
    
    static func chargerAccessibilityLabel(id: String, rate: Int) -> String {
        return "Charger \(id), rate \(rate) kilowatts"
    }
    
    // MARK: - Formatted Strings
    static func chargerTitle(_ id: String) -> String {
        return "Charger \(id)"
    }
    
    static func truckTitle(_ id: String) -> String {
        return "Truck \(id)"
    }
    
    static func capacityValue(_ capacity: Int) -> String {
        return "\(LocalizedStrings.capacity): \(capacity) \(LocalizedStrings.kwhUnit)"
    }
    
    static func currentValue(_ current: Int) -> String {
        return "\(LocalizedStrings.current): \(current)\(LocalizedStrings.percentUnit)"
    }
    
    static func rateValue(_ rate: Int) -> String {
        return "\(LocalizedStrings.rate): \(rate) \(LocalizedStrings.kwUnit)"
    }
    
    static func hoursLimitValue(_ limit: Int) -> String {
        return "\(LocalizedStrings.hoursLimit): \(limit) \(LocalizedStrings.hoursUnit)"
    }
    
    static func fullyChargedValue(_ charged: Int, _ total: Int) -> String {
        return "\(LocalizedStrings.fullyCharged): \(charged)/\(total)"
    }
    
    static func algorithmValue(_ algorithm: String) -> String {
        return "\(LocalizedStrings.algorithmUsed): \(algorithm)"
    }
    
    static func unscheduledValue(_ trucks: String) -> String {
        return "\(LocalizedStrings.unscheduled): \(trucks)"
    }
    
    static func startValue(_ start: Double) -> String {
        return "\(LocalizedStrings.start): \(String(format: "%.1f", start))\(LocalizedStrings.hoursUnit)"
    }
    
    static func endValue(_ end: Double) -> String {
        return "\(LocalizedStrings.end): \(String(format: "%.1f", end))\(LocalizedStrings.hoursUnit)"
    }
    
    static func durationValue(_ duration: Double) -> String {
        return "\(LocalizedStrings.duration): \(String(format: "%.1f", duration))\(LocalizedStrings.hoursUnit)"
    }
}

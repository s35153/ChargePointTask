//
//  DomainModels.swift
//  ChargePoint_Task
//
//  Created by Sheetal Jha on 27/08/25.
//

import Foundation

struct Truck: Hashable {
    let id: String
    let capacityKWh: Double
    let currentPercent: Double // 0...100
    
    var energyNeededKWh: Double {
        capacityKWh * max(0, (100 - currentPercent) / 100.0)
    }
}

struct Charger: Hashable {
    let id: String
    let rateKW: Double
}

struct Assignment: Hashable {
    let id = UUID()
    let chargerId: String
    let truckId: String
    let startHour: Double
    let endHour: Double
}

struct ScheduleResult {
    let assignments: [Assignment]
    let fullyChargedTruckIds: Set<String>
    let hoursLimit: Double
    
    var trucksChargedCount: Int { fullyChargedTruckIds.count }
}

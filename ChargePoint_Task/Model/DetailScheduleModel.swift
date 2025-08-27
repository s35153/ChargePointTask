//
//  DetailScheduleModel.swift
//  ChargePoint_Task
//
//  Created by Sheetal Jha on 27/08/25.
//

import Foundation

struct ScheduleResult: Hashable {
    let assignments: [Assignment]
    let fullyChargedTruckIds: Set<String>
    let hoursLimit: Double
}

struct DetailScheduleModel {
    let scheduleResult: ScheduleResult
    let allTrucks: [Truck]
    let allChargers: [Charger]
    
}

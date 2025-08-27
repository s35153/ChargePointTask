//
//  ScheduleModel.swift
//  ChargePoint_Task
//
//  Created by Sheetal Jha on 27/08/25.
//

import Foundation

struct Truck: Hashable {
    let id: String
    let capacityKWh: Double
    let currentPercent: Double    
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

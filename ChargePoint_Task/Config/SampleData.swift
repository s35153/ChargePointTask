//
//  SampleData.swift
//  ChargePoint_Task
//
//  Created by Sheetal Jha on 27/08/25.
//

import Foundation

enum SampleData {
    static let trucks: [Truck] = [
        Truck(id: "T1", capacityKWh: 100, currentPercent: 20),
        Truck(id: "T2", capacityKWh: 80, currentPercent: 50),
        Truck(id: "T3", capacityKWh: 120, currentPercent: 10),
        Truck(id: "T4", capacityKWh: 60, currentPercent: 70)
    ]

    static let chargers: [Charger] = [
        Charger(id: "C1", rateKW: 22),
        Charger(id: "C2", rateKW: 11)
    ]
    
    static let hoursLimit: Double = 8
}



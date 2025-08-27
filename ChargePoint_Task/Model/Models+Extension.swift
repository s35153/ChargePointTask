//
//  ScheduleModel+Extension.swift
//  ChargePoint_Task
//
//  Created by Sheetal Jha on 27/08/25.
//

// MARK: - Computed Properties
extension Truck {
    var energyNeededKWh: Double {
        capacityKWh * max(0, (100 - currentPercent) / 100.0)
    }
}

extension ScheduleResult {
    var trucksChargedCount: Int {
        fullyChargedTruckIds.count
    }
}

extension DetailScheduleModel {
    var unscheduledTrucks: [Truck] {
        allTrucks.filter { !scheduleResult.fullyChargedTruckIds.contains($0.id) }
    }
}

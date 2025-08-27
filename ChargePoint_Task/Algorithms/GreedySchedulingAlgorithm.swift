//
//  GreedySchedulingAlgorithm.swift
//  ChargePoint_Task
//
//  Created by Sheetal Jha on 27/08/25.
//

import Foundation

struct GreedySchedulingAlgorithm: SchedulingAlgorithmProtocol {
    func schedule(trucks: [Truck], chargers: [Charger], hoursLimit: Double) -> ScheduleResult {
        let sortedTrucks = trucks.sorted { $0.energyNeededKWh < $1.energyNeededKWh }
        return scheduleWithSortedTrucks(sortedTrucks, chargers: chargers, hoursLimit: hoursLimit)
    }
}

//
//  MaxEnergyFirstSchedulingAlgorithm.swift
//  ChargePoint_Task
//
//  Created by Sheetal Jha on 27/08/25.
//

import Foundation

struct MaxEnergyFirstSchedulingAlgorithm: SchedulingAlgorithmProtocol {
    func schedule(trucks: [Truck], chargers: [Charger], hoursLimit: Double) -> ScheduleResult {
        let sortedTrucks = trucks.sorted { lhs, rhs in
            lhs.energyNeededKWh > rhs.energyNeededKWh
        }

        var heap = PriorityQueue<(Double, Charger)>(sort: { $0.0 < $1.0 })
        for charger in chargers { heap.push((0.0, charger)) }

        var assignments: [Assignment] = []
        var chargedTrucks: Set<String> = []

        for truck in sortedTrucks {
            guard var (availableTime, charger) = heap.pop() else { continue }
            let timeNeeded = truck.energyNeededKWh / charger.rateKW
            let endHour = availableTime + timeNeeded
            if endHour <= hoursLimit {
                assignments.append(Assignment(chargerId: charger.id, truckId: truck.id, startHour: availableTime, endHour: endHour))
                chargedTrucks.insert(truck.id)
                availableTime = endHour
            }
            heap.push((availableTime, charger))
        }

        return ScheduleResult(assignments: assignments, fullyChargedTruckIds: chargedTrucks, hoursLimit: hoursLimit)
    }
}



//
//  SchedulingAlgorithm.swift
//  ChargePoint_Task
//
//  Created by Sheetal Jha on 27/08/25.
//

import Foundation

protocol SchedulingAlgorithm {
    func schedule(trucks: [Truck], chargers: [Charger], hoursLimit: Double) -> ScheduleResult
}

struct GreedySchedulingAlgorithm: SchedulingAlgorithm {
    func schedule(trucks: [Truck], chargers: [Charger], hoursLimit: Double) -> ScheduleResult {
        // Sort trucks: shortest charging time first (greedy)
        let sortedTrucks = trucks.sorted { lhs, rhs in
            lhs.energyNeededKWh < rhs.energyNeededKWh
        }

        // Min-heap of chargers (availableTime, Charger)
        var heap = PriorityQueue<(Double, Charger)>(sort: { $0.0 < $1.0 })
        for charger in chargers {
            heap.push((0.0, charger))
        }

        var assignments: [Assignment] = []
        var chargedTrucks: Set<String> = []

        for truck in sortedTrucks {
            guard var (availableTime, charger) = heap.pop() else { continue }

            let timeNeededHours = truck.energyNeededKWh / charger.rateKW
            let startHour = availableTime
            let endHour = availableTime + timeNeededHours

            if endHour <= hoursLimit {
                let assignment = Assignment(
                    chargerId: charger.id,
                    truckId: truck.id,
                    startHour: startHour,
                    endHour: endHour
                )
                assignments.append(assignment)
                chargedTrucks.insert(truck.id)
                availableTime = endHour
            }

            // push charger back with updated availability (or unchanged if not used)
            heap.push((availableTime, charger))
        }

        return ScheduleResult(
            assignments: assignments,
            fullyChargedTruckIds: chargedTrucks,
            hoursLimit: hoursLimit
        )
    }
}

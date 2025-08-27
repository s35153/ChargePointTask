//
//  Scheduler.swift
//  ChargePoint_Task
//
//  Created by Sheetal Jha on 27/08/25.
//

import Foundation

struct GreedyScheduler {
    static func schedule(trucks: [Truck], chargers: [Charger], hoursLimit: Double) -> ScheduleResult {
        // Sort trucks: shortest charging time first (greedy)
        let sortedTrucks = trucks.sorted {
            $0.energyNeededKWh < $1.energyNeededKWh
        }
        
        // Min-heap of chargers (availableTime, Charger)
        var heap = PriorityQueue<(Double, Charger)>(sort: { $0.0 < $1.0 })
        for c in chargers {
            heap.push((0.0, c))
        }
        
        var assignments: [Assignment] = []
        var chargedTrucks: Set<String> = []
        
        for truck in sortedTrucks {
            guard var (availTime, charger) = heap.pop() else { continue }
            
            let timeNeeded = truck.energyNeededKWh / charger.rateKW
            let start = availTime
            let end = availTime + timeNeeded
            
            if end <= hoursLimit {
                let assignment = Assignment(chargerId: charger.id,
                                            truckId: truck.id,
                                            startHour: start,
                                            endHour: end)
                assignments.append(assignment)
                chargedTrucks.insert(truck.id)
                availTime = end
            }
            
            // push charger back
            heap.push((availTime, charger))
        }
        
        return ScheduleResult(assignments: assignments,
                              fullyChargedTruckIds: chargedTrucks,
                              hoursLimit: hoursLimit)
    }
}

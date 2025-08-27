//
//  SchedulingAlgorithmProtocol.swift
//  ChargePoint_Task
//
//  Created by Sheetal Jha on 27/08/25.
//

import Foundation

protocol SchedulingAlgorithmProtocol {
    func schedule(trucks: [Truck], chargers: [Charger], hoursLimit: Double) -> ScheduleResult
}

// MARK: - Shared Implementation
extension SchedulingAlgorithmProtocol {
    func scheduleWithSortedTrucks(_ sortedTrucks: [Truck], chargers: [Charger], hoursLimit: Double) -> ScheduleResult {
        var chargerHeap = PriorityQueue<(Double, Charger)>(sort: { $0.0 < $1.0 })
        chargers.forEach { chargerHeap.push((0.0, $0)) }
        
        var assignments: [Assignment] = []
        var chargedTrucks: Set<String> = []
        
        for truck in sortedTrucks {
            guard let (availableTime, charger) = chargerHeap.pop() else { continue }
            var currentAvailableTime = availableTime
            
            let timeNeeded = truck.energyNeededKWh / charger.rateKW
            let endTime = availableTime + timeNeeded
            
            if endTime <= hoursLimit {
                assignments.append(Assignment(
                    chargerId: charger.id,
                    truckId: truck.id,
                    startHour: availableTime,
                    endHour: endTime
                ))
                chargedTrucks.insert(truck.id)
                currentAvailableTime = endTime
            }
            
            chargerHeap.push((currentAvailableTime, charger))
        }
        
        return ScheduleResult(
            assignments: assignments,
            fullyChargedTruckIds: chargedTrucks,
            hoursLimit: hoursLimit
        )
    }
}

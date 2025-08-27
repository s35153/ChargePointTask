//
//  DynamicProgrammingSchedulingAlgorithm.swift
//  ChargePoint_Task
//
//  Created by Sheetal Jha on 27/08/25.
//

import Foundation

struct DynamicProgrammingSchedulingAlgorithm: SchedulingAlgorithmProtocol {
    func schedule(trucks: [Truck], chargers: [Charger], hoursLimit: Double) -> ScheduleResult {
        // For optimal solution, we need to explore all possible assignments
        let bestAssignments = findOptimalAssignments(trucks: trucks, chargers: chargers, hoursLimit: hoursLimit)
        
        let fullyChargedTruckIds = Set(bestAssignments.map { $0.truckId })
        
        return ScheduleResult(
            assignments: bestAssignments,
            fullyChargedTruckIds: fullyChargedTruckIds,
            hoursLimit: hoursLimit
        )
    }
    
    private func findOptimalAssignments(trucks: [Truck], chargers: [Charger], hoursLimit: Double) -> [Assignment] {
        // State: (truckIndex, chargerAvailability) -> (maxTrucksCharged, assignments)
        var memo: [String: (Int, [Assignment])] = [:]
        
        func dp(truckIndex: Int, chargerTimes: [Double]) -> (Int, [Assignment]) {
            // Base case: no more trucks to process
            if truckIndex >= trucks.count {
                return (0, [])
            }
            
            // Create memoization key
            let key = "\(truckIndex)_\(chargerTimes.map { String(format: "%.2f", $0) }.joined(separator: ","))"
            if let cached = memo[key] {
                return cached
            }
            
            let currentTruck = trucks[truckIndex]
            let timeNeeded = currentTruck.energyNeededKWh
            
            var bestCount = 0
            var bestAssignments: [Assignment] = []
            
            // Option 1: Skip this truck
            let (skipCount, skipAssignments) = dp(truckIndex: truckIndex + 1, chargerTimes: chargerTimes)
            if skipCount > bestCount {
                bestCount = skipCount
                bestAssignments = skipAssignments
            }
            
            // Option 2: Try assigning to each charger
            for (chargerIndex, charger) in chargers.enumerated() {
                let chargingTime = timeNeeded / charger.rateKW
                let startTime = chargerTimes[chargerIndex]
                let endTime = startTime + chargingTime
                
                // Check if this assignment fits within time limit
                if endTime <= hoursLimit {
                    // Create new charger availability state
                    var newChargerTimes = chargerTimes
                    newChargerTimes[chargerIndex] = endTime
                    
                    // Recursively solve for remaining trucks
                    let (remainingCount, remainingAssignments) = dp(truckIndex: truckIndex + 1, chargerTimes: newChargerTimes)
                    
                    let totalCount = 1 + remainingCount
                    if totalCount > bestCount {
                        bestCount = totalCount
                        
                        let newAssignment = Assignment(
                            chargerId: charger.id,
                            truckId: currentTruck.id,
                            startHour: startTime,
                            endHour: endTime
                        )
                        bestAssignments = [newAssignment] + remainingAssignments
                    }
                }
            }
            
            // Memoize result
            let result = (bestCount, bestAssignments)
            memo[key] = result
            return result
        }
        
        // Initialize all chargers as available at time 0
        let initialChargerTimes = Array(repeating: 0.0, count: chargers.count)
        let (_, optimalAssignments) = dp(truckIndex: 0, chargerTimes: initialChargerTimes)
        
        return optimalAssignments
    }
}

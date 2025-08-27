//
//  ChargePoint_TaskTests.swift
//  ChargePoint_TaskTests
//
//  Created by Sheetal Jha on 27/08/25.
//

import XCTest
@testable import ChargePoint_Task

final class ChargePoint_TaskTests: XCTestCase {

    // MARK: - Model Tests
    
    func testTruckEnergyNeeded() {
        let truck = Truck(id: "T1", capacityKWh: 100, currentPercent: 20)
        XCTAssertEqual(truck.energyNeededKWh, 80.0, accuracy: 0.01)
        
        let fullyChargedTruck = Truck(id: "T2", capacityKWh: 100, currentPercent: 100)
        XCTAssertEqual(fullyChargedTruck.energyNeededKWh, 0.0, accuracy: 0.01)
        
        let emptyTruck = Truck(id: "T3", capacityKWh: 50, currentPercent: 0)
        XCTAssertEqual(emptyTruck.energyNeededKWh, 50.0, accuracy: 0.01)
    }
    
    // MARK: - Algorithm Tests
    
    func testGreedyAlgorithmBasicCase() {
        let trucks = [
            Truck(id: "T1", capacityKWh: 100, currentPercent: 50), // 50 kWh needed
            Truck(id: "T2", capacityKWh: 60, currentPercent: 0)    // 60 kWh needed
        ]
        let chargers = [
            Charger(id: "C1", rateKW: 25) // 2h for T1, 2.4h for T2
        ]
        
        let algorithm = GreedySchedulingAlgorithm()
        let result = algorithm.schedule(trucks: trucks, chargers: chargers, hoursLimit: 8)
        
        XCTAssertEqual(result.assignments.count, 2)
        XCTAssertEqual(result.fullyChargedTruckIds.count, 2)
        XCTAssertTrue(result.fullyChargedTruckIds.contains("T1"))
        XCTAssertTrue(result.fullyChargedTruckIds.contains("T2"))
        
        // T1 should start first (shorter time)
        let t1Assignment = result.assignments.first { $0.truckId == "T1" }!
        XCTAssertEqual(t1Assignment.startHour, 0.0, accuracy: 0.01)
        XCTAssertEqual(t1Assignment.endHour, 2.0, accuracy: 0.01)
        
        let t2Assignment = result.assignments.first { $0.truckId == "T2" }!
        XCTAssertEqual(t2Assignment.startHour, 2.0, accuracy: 0.01)
        XCTAssertEqual(t2Assignment.endHour, 4.4, accuracy: 0.01)
    }
    
    func testMaxEnergyFirstAlgorithm() {
        let trucks = [
            Truck(id: "T1", capacityKWh: 100, currentPercent: 50), // 50 kWh needed
            Truck(id: "T2", capacityKWh: 60, currentPercent: 0)    // 60 kWh needed
        ]
        let chargers = [
            Charger(id: "C1", rateKW: 30)
        ]
        
        let algorithm = MaxEnergyFirstSchedulingAlgorithm()
        let result = algorithm.schedule(trucks: trucks, chargers: chargers, hoursLimit: 8)
        
        XCTAssertEqual(result.assignments.count, 2)
        
        // T2 should start first (higher energy needed)
        let t2Assignment = result.assignments.first { $0.truckId == "T2" }!
        XCTAssertEqual(t2Assignment.startHour, 0.0, accuracy: 0.01)
        XCTAssertEqual(t2Assignment.endHour, 2.0, accuracy: 0.01)
        
        let t1Assignment = result.assignments.first { $0.truckId == "T1" }!
        XCTAssertEqual(t1Assignment.startHour, 2.0, accuracy: 0.01)
    }
    
    func testDynamicProgrammingAlgorithmBasicCase() {
        let trucks = [
            Truck(id: "T1", capacityKWh: 100, currentPercent: 50), // 50 kWh needed, 2.5h on 20kW
            Truck(id: "T2", capacityKWh: 60, currentPercent: 0)    // 60 kWh needed, 3h on 20kW
        ]
        let chargers = [
            Charger(id: "C1", rateKW: 20)
        ]
        
        let algorithm = DynamicProgrammingSchedulingAlgorithm()
        let result = algorithm.schedule(trucks: trucks, chargers: chargers, hoursLimit: 6)
        
        // DP should find optimal solution: both trucks can be charged (2.5 + 3 = 5.5h < 6h)
        XCTAssertEqual(result.assignments.count, 2)
        XCTAssertEqual(result.fullyChargedTruckIds.count, 2)
        XCTAssertTrue(result.fullyChargedTruckIds.contains("T1"))
        XCTAssertTrue(result.fullyChargedTruckIds.contains("T2"))
    }
    
    func testDynamicProgrammingOptimalVsGreedy() {
        // Case where DP finds better solution than greedy
        let trucks = [
            Truck(id: "T1", capacityKWh: 40, currentPercent: 0),  // 40 kWh, 4h on 10kW
            Truck(id: "T2", capacityKWh: 30, currentPercent: 0),  // 30 kWh, 3h on 10kW  
            Truck(id: "T3", capacityKWh: 20, currentPercent: 0)   // 20 kWh, 2h on 10kW
        ]
        let chargers = [
            Charger(id: "C1", rateKW: 10)
        ]
        
        let dpAlgorithm = DynamicProgrammingSchedulingAlgorithm()
        let greedyAlgorithm = GreedySchedulingAlgorithm()
        
        let dpResult = dpAlgorithm.schedule(trucks: trucks, chargers: chargers, hoursLimit: 7)
        let greedyResult = greedyAlgorithm.schedule(trucks: trucks, chargers: chargers, hoursLimit: 7)
        
        // DP should charge T2 and T3 (3+2=5h) vs Greedy charging T3 and T1 (2+4=6h)
        // Both get 2 trucks, but DP explores all possibilities
        XCTAssertGreaterThanOrEqual(dpResult.fullyChargedTruckIds.count, greedyResult.fullyChargedTruckIds.count)
    }
    
    func testMultipleChargers() {
        let trucks = [
            Truck(id: "T1", capacityKWh: 100, currentPercent: 0), // 100 kWh needed
            Truck(id: "T2", capacityKWh: 100, currentPercent: 0)  // 100 kWh needed
        ]
        let chargers = [
            Charger(id: "C1", rateKW: 50), // 2h per truck
            Charger(id: "C2", rateKW: 25)  // 4h per truck
        ]
        
        let algorithm = GreedySchedulingAlgorithm()
        let result = algorithm.schedule(trucks: trucks, chargers: chargers, hoursLimit: 8)
        
        XCTAssertEqual(result.assignments.count, 2)
        XCTAssertEqual(result.fullyChargedTruckIds.count, 2)
        
        // Both should be assigned to different chargers
        let chargerIds = Set(result.assignments.map { $0.chargerId })
        XCTAssertEqual(chargerIds.count, 2)
    }
    
    // MARK: - Edge Cases
    
    func testNoTrucks() {
        let trucks: [Truck] = []
        let chargers = [Charger(id: "C1", rateKW: 50)]
        
        let algorithm = GreedySchedulingAlgorithm()
        let result = algorithm.schedule(trucks: trucks, chargers: chargers, hoursLimit: 8)
        
        XCTAssertEqual(result.assignments.count, 0)
        XCTAssertEqual(result.fullyChargedTruckIds.count, 0)
    }
    
    func testNoChargers() {
        let trucks = [Truck(id: "T1", capacityKWh: 100, currentPercent: 50)]
        let chargers: [Charger] = []
        
        let algorithm = GreedySchedulingAlgorithm()
        let result = algorithm.schedule(trucks: trucks, chargers: chargers, hoursLimit: 8)
        
        XCTAssertEqual(result.assignments.count, 0)
        XCTAssertEqual(result.fullyChargedTruckIds.count, 0)
    }
    
    func testInsufficientTime() {
        let trucks = [
            Truck(id: "T1", capacityKWh: 100, currentPercent: 0) // 100 kWh needed
        ]
        let chargers = [
            Charger(id: "C1", rateKW: 50) // Would take 2 hours
        ]
        
        let algorithm = GreedySchedulingAlgorithm()
        let result = algorithm.schedule(trucks: trucks, chargers: chargers, hoursLimit: 1) // Only 1 hour
        
        XCTAssertEqual(result.assignments.count, 0)
        XCTAssertEqual(result.fullyChargedTruckIds.count, 0)
    }
    
    func testPartialScheduling() {
        let trucks = [
            Truck(id: "T1", capacityKWh: 100, currentPercent: 0), // 100 kWh, 4h on 25kW
            Truck(id: "T2", capacityKWh: 100, currentPercent: 0), // 100 kWh, 4h on 25kW
            Truck(id: "T3", capacityKWh: 100, currentPercent: 0)  // 100 kWh, 4h on 25kW
        ]
        let chargers = [
            Charger(id: "C1", rateKW: 25) // Can handle 2 trucks in 8 hours
        ]
        
        let algorithm = GreedySchedulingAlgorithm()
        let result = algorithm.schedule(trucks: trucks, chargers: chargers, hoursLimit: 8)
        
        XCTAssertEqual(result.assignments.count, 2) // Only 2 can fit
        XCTAssertEqual(result.fullyChargedTruckIds.count, 2)
    }
    
    func testFullyChargedTrucks() {
        let trucks = [
            Truck(id: "T1", capacityKWh: 100, currentPercent: 100), // Already full
            Truck(id: "T2", capacityKWh: 100, currentPercent: 50)   // Needs charging
        ]
        let chargers = [
            Charger(id: "C1", rateKW: 50)
        ]
        
        let algorithm = GreedySchedulingAlgorithm()
        let result = algorithm.schedule(trucks: trucks, chargers: chargers, hoursLimit: 8)
        
        // T1 should be scheduled first (0 time needed), then T2
        XCTAssertEqual(result.assignments.count, 2)
        XCTAssertEqual(result.fullyChargedTruckIds.count, 2)
        
        let t1Assignment = result.assignments.first { $0.truckId == "T1" }!
        XCTAssertEqual(t1Assignment.startHour, 0.0, accuracy: 0.01)
        XCTAssertEqual(t1Assignment.endHour, 0.0, accuracy: 0.01) // No time needed
    }
    
    // MARK: - Priority Queue Tests
    
    func testPriorityQueueBasicOperations() {
        var heap = PriorityQueue<Int>(sort: <)
        
        XCTAssertTrue(heap.isEmpty)
        XCTAssertEqual(heap.count, 0)
        XCTAssertNil(heap.peek())
        XCTAssertNil(heap.pop())
        
        heap.push(5)
        heap.push(3)
        heap.push(7)
        heap.push(1)
        
        XCTAssertFalse(heap.isEmpty)
        XCTAssertEqual(heap.count, 4)
        XCTAssertEqual(heap.peek(), 1)
        
        XCTAssertEqual(heap.pop(), 1)
        XCTAssertEqual(heap.pop(), 3)
        XCTAssertEqual(heap.pop(), 5)
        XCTAssertEqual(heap.pop(), 7)
        XCTAssertNil(heap.pop())
    }
    
    // MARK: - Performance Tests
    
    func testGreedyAlgorithmPerformance() {
        let trucks = (1...100).map { i in
            Truck(id: "T\(i)", capacityKWh: Double.random(in: 50...150), currentPercent: Double.random(in: 0...80))
        }
        let chargers = (1...10).map { i in
            Charger(id: "C\(i)", rateKW: Double.random(in: 10...50))
        }
        
        let algorithm = GreedySchedulingAlgorithm()
        
        measure {
            _ = algorithm.schedule(trucks: trucks, chargers: chargers, hoursLimit: 24)
        }
    }
}

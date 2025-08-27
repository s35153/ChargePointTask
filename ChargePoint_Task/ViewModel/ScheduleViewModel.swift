//
//  ScheduleViewModel.swift
//  ChargePoint_Task
//
//  Created by Sheetal Jha on 27/08/25.
//

import Foundation
import SwiftUI

@MainActor
class ScheduleViewModel: ObservableObject {
    private let algorithm: SchedulingAlgorithm
    @Published var trucks: [Truck] = []
    @Published var chargers: [Charger] = []
    @Published var hoursLimit: Double = 8
    @Published var result: ScheduleResult?

    init(algorithm: SchedulingAlgorithm = GreedySchedulingAlgorithm()) {
        self.algorithm = algorithm
        // Seed with sample data; evaluator can edit in code or UI
        self.trucks = [
            Truck(id: "T1", capacityKWh: 100, currentPercent: 20),
            Truck(id: "T2", capacityKWh: 80, currentPercent: 50),
            Truck(id: "T3", capacityKWh: 120, currentPercent: 10),
            Truck(id: "T4", capacityKWh: 60, currentPercent: 70)
        ]
        self.chargers = [
            Charger(id: "C1", rateKW: 22),
            Charger(id: "C2", rateKW: 11)
        ]
        self.hoursLimit = 8
    }

    func runSchedule() {
        result = algorithm.schedule(trucks: trucks,
                                    chargers: chargers,
                                    hoursLimit: hoursLimit)
    }

    var unscheduledTrucks: [Truck] {
        guard let result else { return [] }
        let charged = result.fullyChargedTruckIds
        return trucks.filter { !charged.contains($0.id) }
    }
}

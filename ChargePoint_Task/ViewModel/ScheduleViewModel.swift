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
    private var algorithm: SchedulingAlgorithm
    @Published var selectedAlgorithmKey: AlgorithmKey = .greedy
    @Published var trucks: [Truck] = []
    @Published var chargers: [Charger] = []
    @Published var hoursLimit: Double = 8
    @Published var result: ScheduleResult?

    init(algorithm: SchedulingAlgorithm = GreedySchedulingAlgorithm(),
         trucks: [Truck] = [],
         chargers: [Charger] = [],
         hoursLimit: Double = 8) {
        self.algorithm = algorithm
        self.trucks = trucks
        self.chargers = chargers
        self.hoursLimit = hoursLimit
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

extension ScheduleViewModel {
    enum AlgorithmKey: String, CaseIterable, Identifiable {
        case greedy = "Shortest Time First"
        case maxEnergy = "Max Energy First"
        var id: String { rawValue }
    }

    func updateAlgorithm(for key: AlgorithmKey) {
        selectedAlgorithmKey = key
        switch key {
        case .greedy:
            algorithm = GreedySchedulingAlgorithm()
        case .maxEnergy:
            algorithm = MaxEnergyFirstSchedulingAlgorithm()
        }
    }
}

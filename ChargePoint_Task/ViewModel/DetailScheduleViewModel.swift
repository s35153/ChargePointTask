//
//  DetailScheduleViewModel.swift
//  ChargePoint_Task
//
//  Created by Sheetal Jha on 27/08/25.
//

import Foundation

@MainActor
class DetailScheduleViewModel: ObservableObject {
    @Published private(set) var model: DetailScheduleModel
    
    init(scheduleResult: ScheduleResult, allTrucks: [Truck], allChargers: [Charger]) {
        self.model = DetailScheduleModel(
            scheduleResult: scheduleResult,
            allTrucks: allTrucks,
            allChargers: allChargers
        )
    }
    
    var hasUnscheduledTrucks: Bool {
        !model.unscheduledTrucks.isEmpty
    }
}

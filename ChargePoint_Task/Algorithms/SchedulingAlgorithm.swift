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

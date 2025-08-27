//
//  ChargePoint_TaskApp.swift
//  ChargePoint_Task
//
//  Created by Sheetal Jha on 27/08/25.
//

import SwiftUI

@main
struct ChargePoint_TaskApp: App {
    @StateObject private var router = AppRouter()
    
    var body: some Scene {
        WindowGroup {
            ContentView(vm: ScheduleViewModel(
                algorithm: GreedySchedulingAlgorithm(),
                trucks: SampleData.trucks,
                chargers: SampleData.chargers,
                hoursLimit: SampleData.hoursLimit
            ))
            .environmentObject(router)
        }
    }
}

//
//  ContentView.swift
//  ChargePoint_Task
//
//  Created by Sheetal Jha on 27/08/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        // mock trucks + chargers
        let trucks = [
            Truck(id: "T1", capacityKWh: 100, currentPercent: 20),
            Truck(id: "T2", capacityKWh: 80, currentPercent: 50),
            Truck(id: "T3", capacityKWh: 120, currentPercent: 10),
            Truck(id: "T4", capacityKWh: 60, currentPercent: 70)
        ]
        
        let chargers = [
            Charger(id: "C1", rateKW: 22),
            Charger(id: "C2", rateKW: 11)
        ]
        
        let schedule = GreedyScheduler.schedule(trucks: trucks,
                                                chargers: chargers,
                                                hoursLimit: 8)
        
        ScheduleView(schedule: schedule)
    }
}

#Preview {
    ContentView()
}

//
//  ScheduleView.swift
//  ChargePoint_Task
//
//  Created by Sheetal Jha on 27/08/25.
//

import SwiftUI

struct ScheduleView: View {
    let schedule: ScheduleResult
    
    var body: some View {
        NavigationView {
            List {
                // Group assignments by charger
                ForEach(groupedByCharger.keys.sorted(), id: \.self) { chargerId in
                    Section(header: Text("Charger \(chargerId)")) {
                        ForEach(groupedByCharger[chargerId] ?? [], id: \.truckId) { assignment in
                            VStack(alignment: .leading) {
                                Text("Truck \(assignment.truckId)")
                                    .font(.headline)
                                Text("Start: \(assignment.startHour, specifier: "%.1f")h")
                                Text("End: \(assignment.endHour, specifier: "%.1f")h")
                            }
                        }
                    }
                }
            }
            .navigationTitle("Charging Schedule")
        }
    }
    
    // Helper: group assignments per charger
    private var groupedByCharger: [String: [Assignment]] {
        Dictionary(grouping: schedule.assignments, by: { $0.chargerId })
    }
}

#Preview {
    let assignments = [
        Assignment(chargerId: "1", truckId: "T1", startHour: 0, endHour: 2),
        Assignment(chargerId: "1", truckId: "T2", startHour: 2, endHour: 5),
        Assignment(chargerId: "2", truckId: "T3", startHour: 0, endHour: 4)
    ]
    let result = ScheduleResult(assignments: assignments,
                                fullyChargedTruckIds: ["T1", "T2", "T3"],
                                hoursLimit: 8)
    
    return ScheduleView(schedule: result)
}

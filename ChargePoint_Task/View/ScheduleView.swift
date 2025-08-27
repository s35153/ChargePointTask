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
        VStack(alignment: .leading, spacing: 12) {
            // Use LazyVStack so this view sizes to its content within outer ScrollView
            LazyVStack(alignment: .leading, spacing: 12) {
                ForEach(groupedByCharger.keys.sorted(), id: \.self) { chargerId in
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Charger \(chargerId)")
                            .font(.headline)
                        ForEach(groupedByCharger[chargerId] ?? [], id: \.id) { assignment in
                            VStack(alignment: .leading, spacing: 4) {
                                Text("Truck \(assignment.truckId)")
                                    .font(.subheadline).bold()
                                HStack {
                                    Text("Start: \(assignment.startHour, specifier: "%.1f")h")
                                    Text("End: \(assignment.endHour, specifier: "%.1f")h")
                                    Spacer()
                                    let duration = assignment.endHour - assignment.startHour
                                    Text("Duration: \(duration, specifier: "%.1f")h")
                                        .foregroundStyle(.secondary)
                                }
                            }
                        }
                    }
                    Divider()
                }
            }
        }
    }
    
    private var groupedByCharger: [String: [Assignment]] {
        Dictionary(grouping: schedule.assignments, by: { $0.chargerId })
    }
}

#Preview {
    let assignments = [
        Assignment(chargerId: "C1", truckId: "T1", startHour: 0, endHour: 2),
        Assignment(chargerId: "C1", truckId: "T2", startHour: 2, endHour: 4),
        Assignment(chargerId: "C2", truckId: "T3", startHour: 0, endHour: 3)
    ]
    let result = ScheduleResult(assignments: assignments,
                                fullyChargedTruckIds: ["T1","T2","T3"],
                                hoursLimit: 8)
    return ScheduleView(schedule: result)
}

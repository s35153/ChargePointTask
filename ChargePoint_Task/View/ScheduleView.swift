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
            LazyVStack(alignment: .leading, spacing: 12) {
                ForEach(groupedByCharger.keys.sorted(), id: \.self) { chargerId in
                    VStack(alignment: .leading, spacing: 8) {
                        Text(LocalizedStrings.chargerTitle(chargerId))
                            .font(.headline)
                        ForEach(groupedByCharger[chargerId] ?? [], id: \.id) { assignment in
                            VStack(alignment: .leading, spacing: 4) {
                                Text(LocalizedStrings.truckTitle(assignment.truckId))
                                    .font(.subheadline).bold()
                                HStack {
                                    Text(LocalizedStrings.startValue(assignment.startHour))
                                    Text(LocalizedStrings.endValue(assignment.endHour))
                                    Spacer()
                                    let duration = assignment.endHour - assignment.startHour
                                    Text(LocalizedStrings.durationValue(duration))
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

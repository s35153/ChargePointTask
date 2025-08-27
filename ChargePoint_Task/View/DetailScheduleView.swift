//
//  DetailScheduleView.swift
//  ChargePoint_Task
//
//  Created by Sheetal Jha on 27/08/25.
//

import SwiftUI

struct DetailScheduleView: View {
    @StateObject private var viewModel: DetailScheduleViewModel
    @EnvironmentObject private var router: AppRouter
    
    init(scheduleResult: ScheduleResult, allTrucks: [Truck], allChargers: [Charger]) {
        self._viewModel = StateObject(wrappedValue: DetailScheduleViewModel(
            scheduleResult: scheduleResult,
            allTrucks: allTrucks,
            allChargers: allChargers
        ))
    }
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                
                GroupBox(LocalizedStrings.summarySection) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text(LocalizedStrings.hoursLimitValue(Int(viewModel.model.scheduleResult.hoursLimit)))
                        Text(LocalizedStrings.fullyChargedValue(viewModel.model.scheduleResult.trucksChargedCount, viewModel.model.allTrucks.count))
                        
                        if viewModel.hasUnscheduledTrucks {
                            Text(LocalizedStrings.unscheduledValue(viewModel.model.unscheduledTrucks.map{ $0.id }.joined(separator: ", ")))
                        }
                    }
                }

                GroupBox(LocalizedStrings.perChargerScheduleSection) {
                    ScheduleView(schedule: viewModel.model.scheduleResult)
                }
            }
            .padding()
        }
        .navigationTitle(LocalizedStrings.detailScheduleTitle)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        DetailScheduleView(
            scheduleResult: ScheduleResult(
                assignments: [
                    Assignment(chargerId: "C1", truckId: "T1", startHour: 0, endHour: 2),
                    Assignment(chargerId: "C2", truckId: "T2", startHour: 0, endHour: 3)
                ],
                fullyChargedTruckIds: ["T1", "T2"],
                hoursLimit: 8
            ),
            allTrucks: SampleData.trucks,
            allChargers: SampleData.chargers
        )
    }
    .environmentObject(AppRouter())
}

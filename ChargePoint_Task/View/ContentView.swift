//
//  ContentView.swift
//  ChargePoint_Task
//
//  Created by Sheetal Jha on 27/08/25.
//

import SwiftUI

struct ContentView: View {
    @StateObject var vm: ScheduleViewModel
    @EnvironmentObject private var router: AppRouter

    var body: some View {
        NavigationStack(path: $router.navigationPath) {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    GroupBox(LocalizedStrings.algorithmSection) {
                        Picker(LocalizedStrings.algorithmSection, selection: $vm.selectedAlgorithmKey) {
                            ForEach(ScheduleViewModel.AlgorithmKey.allCases) { key in
                                Text(key.displayName).tag(key)
                            }
                        }
                        .pickerStyle(.segmented)
                        .onChange(of: vm.selectedAlgorithmKey) { _ in
                            vm.updateAlgorithm(for: vm.selectedAlgorithmKey)
                        }
                    }
                    GroupBox(LocalizedStrings.timeWindowSection) {
                        HStack {
                            Text(LocalizedStrings.hoursLimit)
                            Spacer()
                            Stepper(value: $vm.hoursLimit, in: 1...48, step: 1) {
                                Text("\(Int(vm.hoursLimit)) \(LocalizedStrings.hoursUnit)")
                                    .monospacedDigit()
                            }
                        }
                    }

                    GroupBox(LocalizedStrings.trucksInputsSection) {
                        VStack(alignment: .leading, spacing: 8) {
                            ForEach(vm.trucks, id: \.id) { truck in
                                HStack {
                                    Text(truck.id)
                                        .font(.headline)
                                    Spacer()
                                    Text(LocalizedStrings.capacityValue(Int(truck.capacityKWh)))
                                    Divider()
                                    Text(LocalizedStrings.currentValue(Int(truck.currentPercent)))
                                }
                                .accessibilityElement(children: .combine)
                                .accessibilityLabel(LocalizedStrings.truckAccessibilityLabel(id: truck.id, capacity: Int(truck.capacityKWh), currentPercent: Int(truck.currentPercent)))
                                Divider()
                            }
                        }
                    }

                    GroupBox(LocalizedStrings.chargersInputsSection) {
                        VStack(alignment: .leading, spacing: 8) {
                            ForEach(vm.chargers, id: \.id) { charger in
                                HStack {
                                    Text(charger.id)
                                        .font(.headline)
                                    Spacer()
                                    Text(LocalizedStrings.rateValue(Int(charger.rateKW)))
                                }
                                .accessibilityElement(children: .combine)
                                .accessibilityLabel(LocalizedStrings.chargerAccessibilityLabel(id: charger.id, rate: Int(charger.rateKW)))
                                Divider()
                            }
                        }
                    }

                    Button(action: { 
                        vm.runSchedule()
                        if let result = vm.result {
                            router.navigate(to: .detailScheduler(result))
                        }
                    }) {
                        HStack {
                            Image(systemName: "bolt.fill")
                            Text(LocalizedStrings.computeSchedule)
                        }
                        .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.borderedProminent)
                }
                .padding()
            }
            .navigationTitle(LocalizedStrings.appTitle)
            .navigationDestination(for: NavigationDestination.self) { destination in
                switch destination {
                case .detailScheduler(let result):
                    DetailScheduleView(
                        scheduleResult: result,
                        allTrucks: vm.trucks,
                        allChargers: vm.chargers
                    )
                }
            }
        }
    }
}

#Preview {
    ContentView(vm: ScheduleViewModel(
        algorithm: GreedySchedulingAlgorithm(),
        trucks: SampleData.trucks,
        chargers: SampleData.chargers,
        hoursLimit: SampleData.hoursLimit
    ))
    .environmentObject(AppRouter())
}

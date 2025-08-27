//
//  ContentView.swift
//  ChargePoint_Task
//
//  Created by Sheetal Jha on 27/08/25.
//

import SwiftUI

struct ContentView: View {
    @StateObject var vm: ScheduleViewModel

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    GroupBox("Algorithm") {
                        Picker("Algorithm", selection: $vm.selectedAlgorithmKey) {
                            ForEach(ScheduleViewModel.AlgorithmKey.allCases) { key in
                                Text(key.rawValue).tag(key)
                            }
                        }
                        .pickerStyle(.segmented)
                        .onChange(of: vm.selectedAlgorithmKey) { _ in
                            vm.updateAlgorithm(for: vm.selectedAlgorithmKey)
                        }
                    }
                    GroupBox("Time Window") {
                        HStack {
                            Text("Hours limit")
                            Spacer()
                            Stepper(value: $vm.hoursLimit, in: 1...48, step: 1) {
                                Text("\(Int(vm.hoursLimit)) h")
                                    .monospacedDigit()
                            }
                        }
                    }

                    GroupBox("Trucks (Inputs)") {
                        VStack(alignment: .leading, spacing: 8) {
                            ForEach(vm.trucks, id: \.id) { truck in
                                HStack {
                                    Text(truck.id)
                                        .font(.headline)
                                    Spacer()
                                    Text("Capacity: \(Int(truck.capacityKWh)) kWh")
                                    Divider()
                                    Text("Current: \(Int(truck.currentPercent))%")
                                }
                                .accessibilityElement(children: .combine)
                                .accessibilityLabel("Truck \(truck.id), capacity \(Int(truck.capacityKWh)) kilowatt-hours, current charge \(Int(truck.currentPercent)) percent")
                                Divider()
                            }
                        }
                    }

                    GroupBox("Chargers (Inputs)") {
                        VStack(alignment: .leading, spacing: 8) {
                            ForEach(vm.chargers, id: \.id) { charger in
                                HStack {
                                    Text(charger.id)
                                        .font(.headline)
                                    Spacer()
                                    Text("Rate: \(Int(charger.rateKW)) kW")
                                }
                                .accessibilityElement(children: .combine)
                                .accessibilityLabel("Charger \(charger.id), rate \(Int(charger.rateKW)) kilowatts")
                                Divider()
                            }
                        }
                    }

                    Button(action: { vm.runSchedule() }) {
                        HStack {
                            Image(systemName: "bolt.fill")
                            Text("Compute Schedule")
                        }
                        .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.borderedProminent)

                    if let result = vm.result {
                        GroupBox("Summary") {
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Hours limit: \(Int(result.hoursLimit)) h")
                                Text("Fully charged: \(result.trucksChargedCount)/\(vm.trucks.count)")
                                Text("Algorithm: \(vm.selectedAlgorithmKey.rawValue)")
                                if !vm.unscheduledTrucks.isEmpty {
                                    Text("Unscheduled: \(vm.unscheduledTrucks.map{ $0.id }.joined(separator: ", "))")
                                }
                            }
                        }

                        GroupBox("Per-Charger Schedule") {
                            ScheduleView(schedule: result)
                        }
                    }
                }
                .padding()
            }
            .navigationTitle("Fleet Scheduler")
        }
    }
}

#Preview {
    ContentView(vm: ScheduleViewModel(
        algorithm: GreedySchedulingAlgorithm(),
        trucks: SampleData.trucks,
        chargers: SampleData.chargers,
        hoursLimit: 8
    ))
}

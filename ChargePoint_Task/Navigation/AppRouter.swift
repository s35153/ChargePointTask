//
//  NavigationDestination.swift
//  ChargePoint_Task
//
//  Created by Sheetal Jha on 27/08/25.
//

import SwiftUI

enum NavigationDestination: Hashable, Equatable {
    case detailScheduler(ScheduleResult)
    
    func hash(into hasher: inout Hasher) {
        switch self {
        case .detailScheduler(let result):
            hasher.combine("detailScheduler")
            hasher.combine(result.hoursLimit)
            hasher.combine(result.assignments.count)
            hasher.combine(result.fullyChargedTruckIds)
        }
    }
    
    static func == (lhs: NavigationDestination, rhs: NavigationDestination) -> Bool {
        switch (lhs, rhs) {
        case (.detailScheduler(let lhsResult), .detailScheduler(let rhsResult)):
            return lhsResult.hoursLimit == rhsResult.hoursLimit &&
                   lhsResult.assignments.count == rhsResult.assignments.count &&
                   lhsResult.fullyChargedTruckIds == rhsResult.fullyChargedTruckIds
        }
    }
}

protocol RouterProtocol: ObservableObject {
    var navigationPath: NavigationPath { get set }
    func navigate(to destination: NavigationDestination)
    func navigateBack()
    func popToRoot()
}

@MainActor
class AppRouter: RouterProtocol {
    @Published var navigationPath = NavigationPath()
    
    func navigate(to destination: NavigationDestination) {
        navigationPath.append(destination)
    }
    
    func navigateBack() {
        guard !navigationPath.isEmpty else { return }
        navigationPath.removeLast()
    }
    
    func popToRoot() {
        navigationPath.removeLast(navigationPath.count)
    }
}

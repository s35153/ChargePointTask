//
//  NavigationDestination.swift
//  ChargePoint_Task
//
//  Created by Sheetal Jha on 27/08/25.
//

import SwiftUI

enum NavigationDestination: Hashable {
    case detailScheduler(ScheduleResult)
}

@MainActor
protocol RouterProtocol: ObservableObject {
    var navigationPath: NavigationPath { get set }
    func navigate(to destination: NavigationDestination)
}

@MainActor
class AppRouter: RouterProtocol {
    @Published var navigationPath = NavigationPath()
    
    func navigate(to destination: NavigationDestination) {
        navigationPath.append(destination)
    }
}

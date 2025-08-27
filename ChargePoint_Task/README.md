# Fleet Scheduling App

## Overview

A SwiftUI iOS application that solves the electric fleet charging optimization problem. The app intelligently schedules charging sessions for electric mail trucks across multiple chargers within a specified time window, maximizing the number of fully charged vehicles.

## Problem Statement

**Given:**
- A fleet of electric trucks with varying battery capacities and current charge levels
- Multiple chargers with different charging rates (measured in kW)
- A time constraint (overnight charging window in hours)

**Goal:** Schedule charging sessions to maximize the number of fully charged trucks within the time limit.

**Real-world Example:**
You manage a mail delivery fleet with 4 trucks that need overnight charging in an 8-hour window. You have 2 chargers available - one fast charger (22kW) and one standard charger (11kW). The question is: which trucks should charge when to maximize fleet readiness for the next day?

## Architecture

### MVVM + Router Pattern
The application follows a clean architecture with clear separation of concerns:

- **Models**: Domain models and screen-specific data structures
- **Views**: SwiftUI views with minimal logic
- **ViewModels**: Business logic and state management
- **Router**: Navigation management following the Coordinator pattern
- **Algorithms**: Pluggable scheduling strategies

### SOLID Principles Implementation

**Single Responsibility Principle (SRP)**
- Each class has one reason to change
- ViewModels handle only their specific screen logic
- Models contain only data and computed properties
- Views handle only UI presentation

**Open/Closed Principle (OCP)**
- New scheduling algorithms can be added without modifying existing code
- Router can be extended with new destinations
- ViewModels can be extended with new functionality

**Liskov Substitution Principle (LSP)**
- Any `SchedulingAlgorithmProtocol` implementation can replace another
- `RouterProtocol` implementations are interchangeable

**Interface Segregation Principle (ISP)**
- Protocols are focused and specific (e.g., `RouterProtocol`, `DetailScheduleViewModelProtocol`)
- No client depends on methods it doesn't use

**Dependency Inversion Principle (DIP)**
- High-level modules depend on abstractions, not concretions
- ViewModels depend on protocol abstractions
- Dependency injection used throughout

### Key Components

#### Models (`Model/ScheduleModel.swift`)
```swift
struct Truck: Hashable {
    let id: String
    let capacityKWh: Double
    let currentPercent: Double
    var energyNeededKWh: Double // Computed property
}

struct Charger: Hashable {
    let id: String
    let rateKW: Double
}

struct Assignment: Hashable {
    let chargerId: String
    let truckId: String
    let startHour: Double
    let endHour: Double
}

struct ScheduleResult {
    let assignments: [Assignment]
    let fullyChargedTruckIds: Set<String>
    let hoursLimit: Double
}
```

#### Algorithms (`Algorithms/`)
Two scheduling strategies implementing `SchedulingAlgorithmProtocol`:

**1. Greedy Scheduling Algorithm (Shortest Time First)**
This algorithm prioritizes trucks that need the least charging time. The logic is:
- Calculate charging time for each truck: `energyNeeded / chargerRate`
- Sort trucks by ascending charging time
- Assign trucks to chargers in this order

*Example:* Truck A needs 2 hours, Truck B needs 4 hours → Truck A charges first
*Advantage:* Maximizes throughput by handling quick jobs first
*Best for:* When you want to charge as many trucks as possible

**2. Max Energy First Scheduling Algorithm**
This algorithm prioritizes trucks that need the most energy (longest charging time). The logic is:
- Calculate energy needed for each truck: `capacity × (100 - currentPercent) / 100`
- Sort trucks by descending energy needed
- Assign trucks to chargers in this order

*Example:* Truck A needs 80 kWh, Truck B needs 30 kWh → Truck A charges first
*Advantage:* Ensures high-capacity trucks get priority
*Best for:* When fleet readiness and range are critical

Both algorithms use a shared implementation with a min-heap to efficiently assign trucks to the earliest available charger.

#### Priority Queue (`Utilities/PriorityQueue.swift`)
Generic min-heap implementation for efficient charger availability tracking.

## Key Logic

### Charging Time Calculation
```swift
chargingTime = energyNeededKWh / chargerRateKW
energyNeeded = capacityKWh × (100 - currentPercent) / 100
```

### Scheduling Algorithm Flow
The core scheduling logic follows these steps:

1. **Sort trucks** based on the selected strategy:
   - Greedy: shortest charging time first
   - Max Energy: highest energy needed first

2. **Initialize charger heap** - all chargers start available at time 0

3. **For each truck** (in sorted order):
   - Get the earliest available charger from the heap
   - Calculate how long this truck needs to charge
   - Check if charging would complete within the time limit
   - If yes: create assignment and update charger's next available time
   - If no: skip this truck (it won't fit)
   - Put the charger back in the heap with its updated availability time

4. **Return results** with all successful assignments and list of charged trucks

This approach ensures optimal charger utilization while respecting the time constraint.

### UI Features

**Main Screen (`ContentView`)**
- **Algorithm Selection**: Switch between scheduling strategies
- **Input Display**: Shows truck capacities, current charge levels, and charger rates
- **Results Summary**: Displays charged vs. total trucks and unscheduled vehicles
- **Navigation**: Tap "Compute Schedule" to navigate to detailed results

**Detail Screen (`DetailScheduleView`)**
- **Schedule Overview**: High-level metrics and efficiency indicators
- **Detailed Metrics**: Energy scheduled, utilization rates, active chargers
- **Interactive Timeline**: Hourly view of charging activity
- **Charger Details**: Per-charger schedules with utilization percentages
- **Display Controls**: Sort options and visibility toggles
- **Navigation**: Clean back navigation with Router pattern

## Usage

### Running the App
1. Build and run on iOS simulator or device
2. Use the algorithm picker to compare strategies
3. Tap "Compute Schedule" to generate results

### Modifying Inputs
Edit `Config/SampleData.swift`:
```swift
enum SampleData {
    static let trucks: [Truck] = [
        Truck(id: "T1", capacityKWh: 100, currentPercent: 20),
        // Add more trucks...
    ]
    
    static let chargers: [Charger] = [
        Charger(id: "C1", rateKW: 22),
        // Add more chargers...
    ]
    
    static let hoursLimit: Double = 8
}
```

### Adding New Algorithms
1. Implement `SchedulingAlgorithmProtocol`
2. Add to `ScheduleViewModel.AlgorithmKey` enum
3. Update `updateAlgorithm(for:)` method
4. Add localized name to `LocalizedStrings.swift`

## Testing

### Current Test Coverage
Comprehensive unit tests cover:
- **Model Logic**: Energy calculation edge cases (empty, full, partial charge)
- **Algorithm Behavior**: Basic scheduling, multiple chargers, algorithm differences
- **Edge Cases**: No trucks/chargers, insufficient time, partial scheduling
- **Performance**: Large-scale scheduling scenarios (100 trucks, 10 chargers)
- **Data Structures**: Priority queue operations and heap behavior

### Running Tests
- **Unit Tests**: `Cmd+U` in Xcode or `xcodebuild test`
- **UI Tests**: Not yet implemented (see Future Enhancements)

### Test Examples
```swift
func testGreedyAlgorithmBasicCase() {
    // Tests that greedy algorithm prioritizes shortest charging time
    let trucks = [
        Truck(id: "T1", capacityKWh: 100, currentPercent: 50), // 2h needed
        Truck(id: "T2", capacityKWh: 60, currentPercent: 0)    // 2.4h needed
    ]
    // Verifies T1 charges first (shorter time)
}
```

## Project Structure

```
ChargePoint_Task/
├── App/
│   └── ChargePoint_TaskApp.swift
├── Model/
│   ├── ScheduleModel.swift
│   └── DetailScheduleModels.swift
├── View/
│   ├── ContentView.swift
│   ├── ScheduleView.swift
│   └── DetailScheduleView.swift
├── ViewModel/
│   ├── ScheduleViewModel.swift
│   └── DetailScheduleViewModel.swift
├── Navigation/
│   └── AppRouter.swift
├── Algorithms/
│   ├── SchedulingAlgorithmProtocol.swift
│   ├── GreedySchedulingAlgorithm.swift
│   └── MaxEnergyFirstSchedulingAlgorithm.swift
├── Utilities/
│   └── PriorityQueue.swift
├── Config/
│   └── SampleData.swift
├── Localization/
│   └── LocalizedStrings.swift
└── Tests/
    └── ChargePoint_TaskTests.swift
```

### Architecture Layers

**Presentation Layer**
- Views: SwiftUI views with minimal logic
- ViewModels: Business logic and state management
- Router: Navigation coordination

**Business Layer**
- Algorithms: Scheduling strategy implementations
- Models: Domain entities and business rules

**Infrastructure Layer**
- Utilities: Reusable components (PriorityQueue)
- Configuration: Sample data and localization

## Design Decisions

### Algorithm Choice

**When to use Greedy (Shortest Time First):**
- You have limited time and want to charge as many trucks as possible
- Fleet utilization rate is more important than individual truck range
- Most trucks have similar charging needs
- Example scenario: Urban delivery fleet with short routes

**When to use Max Energy First:**
- Long-range capability is critical for your fleet operations
- You prefer fewer, fully-charged trucks over many partially-charged ones
- Trucks have significantly different charging requirements
- Example scenario: Long-haul freight or emergency services

### Technical Choices

**Architecture Patterns**
- **MVVM + Router**: Clean separation with centralized navigation
- **Protocol-Oriented Design**: Easy algorithm swapping and testing
- **Dependency Injection**: Loose coupling and better testability
- **SOLID Principles**: Maintainable and extensible codebase

**Data Structures & Algorithms**
- **Min-Heap**: Efficient O(log n) charger assignment
- **Greedy Algorithms**: Practical solutions with good performance

**UI/UX Design**
- **SwiftUI**: Modern declarative UI framework
- **Navigation Stack**: iOS 16+ navigation with type safety
- **Centralized Localization**: Future-ready for internationalization
- **Accessibility**: VoiceOver support and semantic labels

### Assumptions
- Linear charging curve (no tapering)
- Zero switchover time between trucks
- Once started, trucks must charge to 100%
- Chargers can only handle one truck at a time

## Future Enhancements

### Algorithm Improvements
- **Optimal Scheduling**: Dynamic programming or integer linear programming for true optimality
- **Priority-Based**: Weight trucks by importance/route criticality
- **Predictive**: Consider historical charging patterns and truck usage

### UI/UX Enhancements
- **Interactive Timeline**: Gantt chart visualization of charging schedule
- **Editable Inputs**: Add/remove/modify trucks and chargers directly in the UI
- **Real-time Updates**: Live scheduling as inputs change
- **Export Options**: Share schedules as PDF or calendar events
- **UI Tests**: Comprehensive UI test suite with accessibility identifiers
- **Accessibility Identifiers**: Add testable identifiers to all interactive elements for automated testing

### Technical Improvements
- **Persistence**: Core Data or CloudKit for fleet management
- **Networking**: Remote fleet monitoring and control
- **Background Processing**: Automatic re-scheduling based on truck arrivals
- **Advanced Analytics**: Charging efficiency metrics and optimization suggestions
- **UI Testing Framework**: Implement XCUITest suite for end-to-end testing

### Scalability
- **Multi-location**: Handle multiple charging depots
- **Fleet Types**: Different vehicle types with varying charging profiles
- **Integration**: Connect with fleet management systems and charging networks

## Performance Characteristics

- **Time Complexity**: O(n log m) where n = trucks, m = chargers
- **Space Complexity**: O(n + m) for assignments and charger heap
- **Tested Scale**: 100 trucks, 10 chargers in <100ms

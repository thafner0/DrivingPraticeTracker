//
//  Learner.swift
//  DrivingPraticeTracker
//
//  Created by Trevor Hafner on 4/20/26.
//

import Foundation

@Observable
class Learner: Identifiable, Codable, Hashable {
    static func == (lhs: borrowing Learner, rhs: borrowing Learner) -> Bool {
        return lhs.name == rhs.name && lhs.drivingLicenseOrPermitNumber == rhs.drivingLicenseOrPermitNumber && lhs.supervisorRequired == rhs.supervisorRequired && lhs.goal == rhs.goal
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(name)
        hasher.combine(drivingLicenseOrPermitNumber)
        hasher.combine(supervisorRequired)
        hasher.combine(goal)
    }
    
    var name = ""
    var drivingLicenseOrPermitNumber = ""
    var supervisorRequired = true
    var goal: Goal?
    
    var sessions: [Session]?
    
    var accruedTime: Duration {
        guard let sessions else {
            return .zero
        }
        return sessions.reduce(Duration.zero) { partialResult, nextSession in
            return partialResult + (nextSession.duration ?? .zero)
        }
    }
    
    init(name: String, drivingLicenseOrPermitNumber: String, supervisorRequired: Bool = true, goal: Goal?) {
        self.name = name
        self.drivingLicenseOrPermitNumber = drivingLicenseOrPermitNumber
        self.supervisorRequired = supervisorRequired
        self.goal = goal
    }
}

struct Goal: Codable, Hashable {
    var minimumTimePeriodLength: DateComponents?
    var components: [Component]
    
    struct Component: Codable, Hashable {
        var conditions: [Condition] = Condition.allCases
        var duration: Duration?
        var distance: Measurement<UnitLength>?
        
        enum Condition: String, Codable, CaseIterable {
            case day
            case night
        }
    }
}

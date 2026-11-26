//
//  Learner.swift
//  DrivingPraticeTracker
//
//  Created by Trevor Hafner on 4/20/26.
//

import Foundation

@Observable
class Learner: Identifiable, Codable {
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

struct Goal: Codable {
    var minimumTimePeriodLength: DateComponents?
    var components: [Component]
    
    struct Component: Codable {
        var conditions: [Condition] = Condition.allCases
        var duration: Duration?
        var distance: Measurement<UnitLength>?
        
        enum Condition: String, Codable, CaseIterable {
            case day
            case night
        }
    }
}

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
    
    // TODO: Change to Duration
    var accruedTime: Int {
        guard let sessions else {
            return 0
        }
        let accruedTimeSeconds = sessions.reduce(0) { partialResult, nextSession in
            guard let start = nextSession.start, let end = nextSession.end else {
                return partialResult
            }
            return partialResult + start.distance(to: end)
        }
        return Int(accruedTimeSeconds / 3600)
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
        var hours: Int?
        var distance: Measurement<UnitLength>?
        
        enum Condition: String, Codable, CaseIterable {
            case day
            case night
        }
    }
}

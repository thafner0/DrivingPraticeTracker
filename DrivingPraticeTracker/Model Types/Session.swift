//
//  Session.swift
//  DrivingPraticeTracker
//
//  Created by Trevor Hafner on 24/11/26.
//

import Foundation

@Observable
class Session: Identifiable, Codable {
    var start: Date?
    var end: Date?
    
    var duration: Duration? {
        guard let start, let end else { return nil }
        return .seconds(start.distance(to: end))
    }
    
    var rawDrivenDistance: Measurement<UnitLength>?
    
    // Only if required to compute the converted driven distance without using formatters
    //var convertedDrivingDistance: Double { }
    
    var daylightCondition: DaylightCondition
    var weatherConditions: String
    var notes: String
    var timestamp: Date
    
    // maybe make optional for right after creation
    var timeRecordingMethod: RecordingMethod
    
    var car: Car?
    var learner: Learner?
    var supervisor: Supervisor?
    
    enum DaylightCondition: Codable {
        case day
        case night
    }

    enum RecordingMethod: Codable {
        case manual
        case semiAutomatic
        case automatic
    }
    
    init(start: Date? = nil, end: Date? = nil, rawDrivenDistance: Measurement<UnitLength>? = nil, daylightCondition: DaylightCondition, weatherConditions: String = "", notes: String = "", timestamp: Date = Date(), timeRecordingMethod: RecordingMethod, car: Car? = nil, learner: Learner? = nil) {
        self.start = start
        self.end = end
        self.rawDrivenDistance = rawDrivenDistance
        self.daylightCondition = daylightCondition
        self.weatherConditions = weatherConditions
        self.notes = notes
        self.timestamp = timestamp
        self.timeRecordingMethod = timeRecordingMethod
        self.car = car
        self.learner = learner
    }
}


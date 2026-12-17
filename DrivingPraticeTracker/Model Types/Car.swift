//
//  Car.swift
//  DrivingPraticeTracker
//
//  Created by Trevor Hafner on 11/11/26.
//

import Foundation

@Observable
class Car: Identifiable, Codable {
    var name: String
    var isArchived = false
    var make: String
    var model: String
    var year: Int?
    var trimLevel: String
    var odometerUnits: DistanceUnit
    var registrationNumber: String
    
    var transmissionType: TransmissionType
    
    var maximumPassengerCapacity: Int?
    var maximumLoadedWeight: Measurement<UnitMass>?
    
    var sessions: [Session]?
    
    init(
        name: String,
        isArchived: Bool = false,
        make: String,
        model: String,
        year: Int? = nil,
        trimLevel: String,
        odometerUnits: DistanceUnit,
        registrationNumber: String,
        maximumPassengerCapacity: Int? = nil,
        maximumLoadedWeight: Measurement<UnitMass>? = nil,
        sessions: [Session]? = nil,
        transmissionType: TransmissionType
    ) {
        self.name = name
        self.isArchived = isArchived
        self.make = make
        self.model = model
        self.year = year
        self.trimLevel = trimLevel
        self.odometerUnits = odometerUnits
        self.registrationNumber = registrationNumber
        self.maximumPassengerCapacity = maximumPassengerCapacity
        self.maximumLoadedWeight = maximumLoadedWeight
        self.sessions = sessions
        self.transmissionType = transmissionType
    }

    enum DistanceUnit: String, Codable, Hashable, CaseIterable {
        case miles
        case kilometers
    }
    
    enum TransmissionType: CustomStringConvertible, Codable, Hashable, CaseIterable {
        case manualWithoutClutch
        case manualWithClutch
        case automatic
        
        var description: String {
            switch self {
            case .manualWithoutClutch:
                return "Manual without Clutch Pedal"
            case .manualWithClutch:
                return "Manual with Clutch Pedal"
            case .automatic:
                return "Automatic"
            }
        }
    }
}

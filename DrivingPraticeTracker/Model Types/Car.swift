//
//  Car.swift
//  DrivingPraticeTracker
//
//  Created by Trevor Hafner on 11/11/26.
//

import Foundation

@Observable
class Car: Identifiable, Codable {
    var id = UUID() // remove when SwiftData is implemented
    
    var name: String
    var isArchived = false
    var make: String
    var model: String
    var year: Int?
    var trimLevel: String
    var odometerUnits: DistanceUnit
    var registrationNumber: String
    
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
        sessions: [Session]? = nil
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
    }

    enum DistanceUnit: Codable {
        case miles
        case kilometers
    }
    
    private enum CodingKeys: CodingKey {
        case name
        case isArchived
        case make
        case model
        case year
        case trimLevel
        case odometerUnits
        case registrationNumber
        case maximumPassengerCapacity
        case maximumLoadedWeight
    }
    
    required init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.name = try container.decode(String.self, forKey: .name)
        self.isArchived = try container.decode(Bool.self, forKey: .isArchived)
        self.make = try container.decode(String.self, forKey: .make)
        self.year = try container.decode(Int?.self, forKey: .year)
        self.trimLevel = try container.decode(String.self, forKey: .trimLevel)
        self.odometerUnits = try container.decode(DistanceUnit.self, forKey: .odometerUnits)
        self.registrationNumber = try container.decode(String.self, forKey: .registrationNumber)
        self.model = try container.decode(String.self, forKey: .model)

        self.maximumPassengerCapacity = try container.decode(Int?.self, forKey: .maximumPassengerCapacity)
        self.maximumLoadedWeight = try container.decode(Measurement<UnitMass>?.self, forKey: .maximumLoadedWeight)
    }
    
    func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(self.name, forKey: .name)
        try container.encode(self.isArchived, forKey: .isArchived)
        try container.encode(self.make, forKey: .make)
        try container.encode(self.year, forKey: .year)
        try container.encode(self.trimLevel, forKey: .trimLevel)
        try container.encode(self.odometerUnits, forKey: .odometerUnits)
        try container.encode(self.registrationNumber, forKey: .registrationNumber)
        try container.encode(self.maximumPassengerCapacity, forKey: .maximumPassengerCapacity)
        try container.encode(self.maximumLoadedWeight, forKey: .maximumLoadedWeight)
    }
}

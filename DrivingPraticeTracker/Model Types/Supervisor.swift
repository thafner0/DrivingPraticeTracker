//
//  Supervisor.swift
//  DrivingPraticeTracker
//
//  Created by Trevor Hafner on 24/11/26.
//

import Foundation

@Observable
class Supervisor: Identifiable, Codable {
    var name: String
    var drivingLicenseNumber: String
    
    var sessionsSupervised: [Session]?
}

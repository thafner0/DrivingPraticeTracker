//
//  DashboardProgressCell.swift
//  DrivingPraticeTracker
//
//  Created by Trevor Hafner on 4/13/26.
//

import SwiftUI

struct DashboardProgressCell: View {
    let username: String
    let goal: Goal
    let accruedTime: Duration
    
    var goalTime: Duration {
        goal.components.reduce(.seconds(0)) { runningTotal, nextComponent in
            runningTotal + (nextComponent.duration ?? .seconds(0))
        }
    }
    
    private var completedDurationFormat = Duration.UnitsFormatStyle(allowedUnits: [.hours, .minutes], width: .wide)
    private var boundsDurationFormat = Duration.UnitsFormatStyle(allowedUnits: [.hours, .minutes], width: .narrow)
    
    var body: some View {
        VStack {
            Text("You're off to a good start this week \(username), keep up the good work!")
            
            Spacer()
            
            Gauge(value: Double(accruedTime.attoseconds), in: 0...Double(goalTime.attoseconds)) {
                Text("Total Hours")
            } currentValueLabel: {
                Text(accruedTime, format: completedDurationFormat)
            } minimumValueLabel: {
                Text(Duration.seconds(0), format: boundsDurationFormat)
            } maximumValueLabel: {
                Text(goalTime, format: boundsDurationFormat)
            }
        }
    }
}

#Preview {
    List {
        DashboardProgressCell(username: "Trevor", goal: SampleData.learners[1].goal!, accruedTime:             Duration.seconds(Double.random(in: 0...50) * 3600))
    }
}

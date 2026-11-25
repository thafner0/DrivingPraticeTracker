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
    let accruedTime: Int
    
    var goalTime: Double {
        goal.components.reduce(0) { runningTotal, nextComponent in
            runningTotal + Double(nextComponent.hours ?? 0)
        }
    }
    
    private var completedDurationFormat = Duration.UnitsFormatStyle(allowedUnits: [.hours, .minutes], width: .wide)
    private var boundsDurationFormat = Duration.UnitsFormatStyle(allowedUnits: [.hours, .minutes], width: .narrow)
    
    var body: some View {
        VStack {
            Text("You're off to a good start this week \(username), keep up the good work!")
            
            Spacer()
            
            Gauge(value: Double(accruedTime), in: 0...goalTime) {
                Text("Total Hours")
            } currentValueLabel: {
                Text(Duration.seconds(accruedTime), format: completedDurationFormat)
            } minimumValueLabel: {
                Text(Duration.seconds(0), format: boundsDurationFormat)
            } maximumValueLabel: {
                Text(Duration.seconds(goalTime * 3600), format: boundsDurationFormat)
            }
        }
    }
}

#Preview {
    List {
        DashboardProgressCell(username: "Trevor", goal: SampleData.learners[1].goal!, accruedTime: Int.random(in: 0...50) * 3600)
    }
}

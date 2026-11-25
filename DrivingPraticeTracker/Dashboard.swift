//
//  Dashboard.swift
//  DrivingPraticeTracker
//
//  Created by Trevor Hafner on 4/13/26.
//

import SwiftUI

struct Dashboard: View {
    @Bindable var currentLearner: Learner
    
    var body: some View {
        List {
            if let goal = currentLearner.goal {
                Section {
                    DashboardProgressCell(username: currentLearner.name, goal: goal, accruedTime: currentLearner.accruedTime)
                }
            }
            
            Section {
                Button("Record Session", systemImage: "stopwatch.fill") {
                    // open sheet with stopwatch recording view
                }
            }
            
            Section {
                Button("Switch User", image: ImageResource(name: "person.2.front.selected", bundle: .main)) {
                    // pop up menu or sheet to select new user
                }
            }
        }
        .navigationTitle("\(currentLearner.name)'s Dashboard")
    }
}

#Preview {
    NavigationStack {
        Dashboard(currentLearner: SampleData.learners[0])
    }
}

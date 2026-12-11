//
//  Dashboard.swift
//  DrivingPraticeTracker
//
//  Created by Trevor Hafner on 4/13/26.
//

import SwiftUI

struct Dashboard: View {
    @Binding var currentLearner: Learner
    @Binding var userInitiatedSwitchLearner: Bool
    
    private var navigationTitle: String {
        return "\(currentLearner.name)'s Dashboard"
    }
    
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
                    userInitiatedSwitchLearner = true
                }
            }
        }
        .navigationTitle(navigationTitle)
    }
}

#Preview {
    @Previewable @State var learner = SampleData.learners.randomElement()!
    
    @Previewable @State var userInitiatedSwitchLearner = false
    
    NavigationStack {
        Dashboard(currentLearner: $learner, userInitiatedSwitchLearner: $userInitiatedSwitchLearner)
    }
}

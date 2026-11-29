//
//  Dashboard.swift
//  DrivingPraticeTracker
//
//  Created by Trevor Hafner on 4/13/26.
//

import SwiftUI

struct Dashboard: View {
    @Binding var currentLearner: Learner?
    @State var manualChangeLearner = false
    
    private var navigationTitle: String {
        if let currentLearner {
            return "\(currentLearner.name)'s Dashboard"
        } else {
            return "Dashboard"
        }
    }
    
    var body: some View {
        List {
            if let currentLearner, let goal = currentLearner.goal {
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
                    manualChangeLearner = true
                }
            }
        }
        .navigationTitle(navigationTitle)
        .sheet(isPresented: Binding(get: { currentLearner == nil || manualChangeLearner}, set: { newValue in manualChangeLearner = newValue })) {
            LearnerSelectionView(currentLearner: $currentLearner)
        }
    }
}

#Preview {
    @Previewable @State var learner = SampleData.learners.randomElement()
    
    NavigationStack {
        Dashboard(currentLearner: $learner)
    }
}

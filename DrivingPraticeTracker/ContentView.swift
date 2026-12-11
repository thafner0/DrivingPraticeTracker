//
//  ContentView.swift
//  DrivingPraticeTracker
//
//  Created by Trevor Hafner on 4/13/26.
//

import SwiftUI

struct ContentView: View {
    @State var currentLearner: Learner?
    @State var userIntiatedSwitchLearner = false

    var body: some View {
        TabView {
            Tab("Dashboard", systemImage: "house.and.flag.fill") {
                if let currentLearner = Binding($currentLearner) {
                    NavigationStack {
                        Dashboard(currentLearner: currentLearner, userInitiatedSwitchLearner: $userIntiatedSwitchLearner)
                    }
                }
            }
            
            Tab("Cars", systemImage: "car.2.fill") {
                NavigationStack {
                    CarList()
                }
            }
        }
        .sheet(isPresented: Binding(get: { currentLearner == nil || userIntiatedSwitchLearner}, set: { newValue in userIntiatedSwitchLearner = newValue })) {
            LearnerSelectionView(currentLearner: $currentLearner)
        }
    }
}

#Preview {
    ContentView()
}

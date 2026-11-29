//
//  ContentView.swift
//  DrivingPraticeTracker
//
//  Created by Trevor Hafner on 4/13/26.
//

import SwiftUI

struct ContentView: View {
    @State var currentLearner: Learner?
    
    var body: some View {
        TabView {
            Tab("Dashboard", systemImage: "house.and.flag.fill") {
                NavigationStack {
                    Dashboard(currentLearner: $currentLearner)
                }
            }
        }
    }
}

#Preview {
    ContentView()
}

//
//  LearnerSelectionView.swift
//  DrivingPraticeTracker
//
//  Created by Trevor Hafner on 28/11/26.
//

import SwiftUI

struct LearnerSelectionView: View {
    private let learners: [Learner] = SampleData.learners
    @Binding var currentLearner: Learner?
    @Environment(\.dismiss) var dismissSheet
    
    var body: some View {
        NavigationStack {
            List(learners, selection: $currentLearner) { learner in
                LearnerCell(learner: learner).tag(learner)
            }
            .navigationTitle("Select a learner")
            .onChange(of: currentLearner) {
                dismissSheet()
            }
        }
    }
}

#Preview {
    @Previewable @State var currentLearner: Learner?
    
    LearnerSelectionView(currentLearner: .constant(nil))
}

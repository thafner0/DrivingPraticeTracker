//
//  LearnerCell.swift
//  DrivingPraticeTracker
//
//  Created by Trevor Hafner on 28/11/26.
//

import SwiftUI

struct LearnerCell: View {
    let learner: Learner
    
    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                Text(learner.name)
            }
            Spacer()
        }
    }
}

#Preview {
    LearnerCell(learner: SampleData.learners.randomElement()!)
}

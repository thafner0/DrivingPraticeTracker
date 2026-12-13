//
//  VerticallyStackedLabeledContent.swift
//  DrivingPraticeTracker
//
//  Created by Trevor Hafner on 13/12/26.
//


import SwiftUI

struct VerticallyStackedLabeledContent: LabeledContentStyle {
    func makeBody(configuration: Configuration) -> some View {
        VStack(alignment: .leading) {
            configuration
                .label
                .font(.caption)
            configuration
                .content
        }
            
    }
}

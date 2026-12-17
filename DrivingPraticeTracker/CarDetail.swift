//
//  CarDetail.swift
//  DrivingPraticeTracker
//
//  Created by Trevor Hafner on 13/12/26.
//

import SwiftUI

struct CarDetail: View {
    @Bindable var car: Car
    @Environment(\.editMode) var editMode
    
    var navigationTitle: String {
        if !car.name.isEmpty {
            car.name
        } else {
            "Car Detail"
        }
    }
    
    private let yearNumberFormat = IntegerFormatStyle<Int>()
        .grouping(.never)
    
    var body: some View {
        List {
            Section(header: Text("Primary Car Details")) {
                ControlledEditingLabeledContent(label: "Name", contentRequired: true, textContent: $car.name)
                
                ControlledEditingLabeledContent(label: "Make", contentRequired: true, textContent: $car.make)
                
                ControlledEditingLabeledContent(label: "Model", contentRequired: false, textContent: $car.model)
                    
                ControlledEditingLabeledValue(label: "Year", contentRequired: false, value: $car.year, format: yearNumberFormat)
                
                LabeledContent("Trim Level") {
                    EditingOnlyTextField(valueIsRequired: false, text: $car.trimLevel)
                }
            }
        }
        .navigationTitle(car.name)
        .labeledContentStyle(VerticallyStackedLabeledContent())
        .toolbar {
            EditButton()
                .disabled(car.name.isEmpty || car.make.isEmpty)
        }
    }
}

private struct ControlledEditingLabeledContent: View {
    let label: String
    let contentRequired: Bool
    @Binding var textContent: String
    @Environment(\.editMode) var editMode
    
    private var prompt: Text {
        if contentRequired {
            Text("Required")
        } else {
            Text("Optional")
        }
    }
    
    var body: some View {
        if !textContent.isEmpty || editMode?.wrappedValue.isEditing == true {
            LabeledContent(label) {
                if editMode?.wrappedValue.isEditing == true {
                    TextField(label, text: $textContent, prompt: prompt)
                        .textFieldStyle(.roundedBorder)
                } else {
                    Text(textContent)
                }
            }
        }
    }
}

private struct ControlledEditingLabeledValue<V,F>: View where F: ParseableFormatStyle, F.FormatInput == V, F.FormatOutput == String, V: Equatable {
    let label: String
    let contentRequired: Bool
    @Binding var value: V?
    let format: F
    @Environment(\.editMode) var editMode
    
    private var prompt: Text {
        if contentRequired {
            Text("Required")
        } else {
            Text("Optional")
        }
    }
    
    var body: some View {
        if editMode?.wrappedValue.isEditing == true {
            LabeledContent(label) {
                TextField(label, value: $value, format: format, prompt: prompt)
                    .textFieldStyle(.roundedBorder)
            }
        } else if let value {
            LabeledContent(label) {
                Text(value, format: format)
            }
        }
    }
}

private struct EditingOnlyTextField: View {
    let valueIsRequired: Bool
    @Binding var text: String
    @Environment(\.editMode) private var editMode
    
    var textFieldPlaceholderText: String {
        if valueIsRequired {
            "Required"
        } else {
            "Optional"
        }
    }
    
    var body: some View {
        if editMode?.wrappedValue.isEditing == true {
            TextField(textFieldPlaceholderText, text: $text)
                .textFieldStyle(.roundedBorder)
        } else {
            if valueIsRequired || !text.isEmpty {
                Text(text)
            }
        }
    }
}

#Preview {
    @Previewable @State var editMode = EditMode.inactive
    
    NavigationStack {
        CarDetail(car: SampleData.cars[0])
            .environment(\.editMode, $editMode)
    }
}



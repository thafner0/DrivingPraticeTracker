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
                
                ControlledEditingLabeledContent(label: "Model", textContent: $car.model)
                    
                ControlledEditingLabeledContent(label: "Year", value: $car.year, format: yearNumberFormat)
                
                ControlledEditingLabeledContent(label: "Trim Level", textContent: $car.trimLevel)
                
                ControlledEditingLabeledContent(label: "Registration Number", textContent: $car.registrationNumber)
            }
            
            Section {
                Picker("Odometer Distance Units", selection: $car.odometerUnits) {
                    ForEach(Car.DistanceUnit.allCases, id: \.self) { unit in
                        Text(unit.rawValue)
                    }
                }
            }
            
            Section {
                Picker(selection: $car.transmissionType) {
                    ForEach(Car.TransmissionType.allCases, id: \.self) { type in
                        Text(type.description)
                    }
                } label: {
                    EmptyView()
                }
                .pickerStyle(.inline)
            } header: {
                Text("Transmission Type")
            } footer: {
                Text("Manual transmissions that lack a clutch pedal still require the driver to change gears at all times. Automatic transmissions may allow the driver to take partial or complete manual control of gear changes.")
            }
            
            Section {
                ControlledEditingLabeledContent(label: "Maximum Passenger Capacity", value: $car.maximumPassengerCapacity, format: .number)
            } header: {
                Text("Regulatory Class Information")
            }
        }
        .navigationTitle(car.name)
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
        if editMode?.wrappedValue.isEditing == true {
            LabeledContent(label) {
                TextField(label, text: $textContent, prompt: prompt)
                    .fixedSize()
                    .multilineTextAlignment(.trailing)
            }
        } else if !textContent.isEmpty {
            LabeledContent(label) {
                Text(textContent)
            }
        }
    }
    
    init(label: String, contentRequired: Bool = false, textContent: Binding<String>) {
        self.label = label
        self.contentRequired = contentRequired
        self._textContent = textContent
    }
    
    init<V: Equatable, F: ParseableFormatStyle>(label: String, contentRequired: Bool = false, value: Binding<V?>, format: F) where F.FormatInput == V, F.FormatOutput == String {
        self.label = label
        self.contentRequired = contentRequired
        
        self._textContent = Binding(get: {
            if let binding = Binding(value) {
                format.format(binding.wrappedValue)
            } else {
                ""
            }
        }, set: { newValue in
            do {
                guard newValue != "" else {
                    value.wrappedValue = nil
                    return
                }
                let formattedNewValue = try format.parseStrategy.parse(newValue)
                value.wrappedValue = formattedNewValue
            } catch {
                // Log error here
            }
        })
    }
}

#Preview {
    @Previewable @State var editMode = EditMode.inactive
    
    NavigationStack {
        CarDetail(car: SampleData.cars[0])
            .environment(\.editMode, $editMode)
    }
}



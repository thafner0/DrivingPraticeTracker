//
//  CarCell.swift
//  DrivingPraticeTracker
//
//  Created by Trevor Hafner on 10/12/26.
//

import SwiftUI

struct CarCell: View {
    let car: Car
    
    private var carDescription: String {
        var components = [String]()
        if let year = car.year {
            components.append(year.formatted(.number.grouping(.never)))
        }
        components.append(car.make)
        if !car.model.isEmpty {
            components.append(car.model)
        }
        if !car.trimLevel.isEmpty {
            components.append(car.trimLevel)
        }
        return components.joined(separator: " ")
    }
    
    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                Text(car.name)
                Text(carDescription)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            
            Spacer()
            
            if car.transmissionType == .manual(clutchPedal: true) {
                Image(systemName: "gearshift.layout.sixspeed")
                    .foregroundStyle(.secondary)
            }
        }
    }
}

#Preview {
    CarCell(car: SampleData.cars.randomElement()!)
}

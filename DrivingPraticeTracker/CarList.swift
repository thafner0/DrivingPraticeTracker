//
//  CarList.swift
//  DrivingPraticeTracker
//
//  Created by Trevor Hafner on 10/12/26.
//

import SwiftUI

struct CarList: View {
    @State private var cars: [Car] = SampleData.cars
    
    var body: some View {
        List(cars) { car in
            NavigationLink {
                CarDetail(car: car)
            } label: {
                CarCell(car: car)
            }
        }
        .navigationTitle("Cars")
    }
}

#Preview {
    NavigationStack {
        CarList()
    }
}

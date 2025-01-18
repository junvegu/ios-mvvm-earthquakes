//
//  CustomDatePicker.swift
//  Earthquakes
//
//  Created by Junior Quevedo Gutiérrez  on 17/01/25.
//

import Foundation
import SwiftUI
import Dodada

struct DatePickerView: View {
    @ObservedObject var output: HomeViewModel.Output
    @ObservedObject var triggers: HomeView.Triggers
    @State private var showStartDatePicker = false
    @State private var showEndDatePicker = false

    var body: some View {
        HStack {
            // Start Date Picker
            Button(action: {
                showStartDatePicker.toggle()
            }) {
                HStack {
                    Text("Start Date:")
                        .font(.callout)
                        .bold()
                    Text(output.startDate, style: .date)
                        .foregroundColor(.blue)
                }
                .padding()
                .background(Color.gray.opacity(0.2))
                .cornerRadius(8)
            }
            .popover(isPresented: $showStartDatePicker) {
                VStack {
                    DatePicker(
                        "Select Start Date",
                        selection: $output.startDate,
                        displayedComponents: .date
                    )
                    .datePickerStyle(GraphicalDatePickerStyle())
                    .padding()

                    DDDButton("Confirm") {
                        showStartDatePicker = false
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                            triggers.reload.send(())
                        }
                    }
                    .padding()
                }
                .frame(width: 300, height: 400)
            }

            // End Date Picker
            Button(action: {
                showEndDatePicker.toggle()
            }) {
                HStack {
                    Text("End Date:")
                        .font(.callout)
                        .bold()
                    Text(output.endDate, style: .date)
                        .foregroundColor(.blue)
                }
                .padding()
                .background(Color.gray.opacity(0.2))
                .cornerRadius(8)
            }
            .popover(isPresented: $showEndDatePicker) {
                VStack {
                    DatePicker(
                        "Select End Date",
                        selection: $output.endDate,
                        displayedComponents: .date
                    )
                    .datePickerStyle(GraphicalDatePickerStyle())
                    .padding()

                    DDDButton("Confirm") {
                        showEndDatePicker = false
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                            triggers.reload.send(())
                        }
                    }
                    .padding()
                }
                .frame(width: 300, height: 400)
            }
        }
        .apply(token: .callOut, weight: .bold)
        .padding()
    }
}

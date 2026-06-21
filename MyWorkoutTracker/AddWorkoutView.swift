//
//  AddWorkoutView.swift
//  MyWorkoutTracker
//
//  Created by Caitlin on 6/21/26.
//

import SwiftUI

struct AddWorkoutView: View {
    @State var type: Workout.WorkoutType = .elliptical
    @State var duration: Int = 0
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Workout")
                .font(.largeTitle)
                .padding(EdgeInsets(top: 0, leading: 30, bottom: 0, trailing: 0))
            Form {
                Picker("Workout type:", selection: $type) {
                    ForEach(Workout.WorkoutType.allCases, id: \.self) { type in
                        Text(type.rawValue.capitalized)
                            .tag(type)
                    }
                }
                LabeledContent("Workout in minutes:") {
                    TextField("\(duration)", value: $duration, format: .number)
                        .keyboardType(.numberPad)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.trailing)
                }
            }
            Button("Submit") {
                
            }
        }
        .padding(.top)
    }
}

#Preview {
    AddWorkoutView()
}

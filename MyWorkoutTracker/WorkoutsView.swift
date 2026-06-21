//
//  WorkoutsView.swift
//  MyWorkoutTracker
//
//  Created by Caitlin on 6/21/26.
//

import SwiftData
import SwiftUI

struct WorkoutsView: View {
    
    private let viewModel = WorkoutsViewModel()
    
    @Environment(\.modelContext) var modelContext
    @Query var workouts: [Workout]
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(workouts) { workout in
                    Text(workout.type.rawValue)
                }
            }
            .navigationTitle("Workouts")
            .toolbar {
                NavigationLink("Add a workout") {
                    AddWorkoutView()
                }
            }
        }
    }
}

#Preview {
    WorkoutsView()
}

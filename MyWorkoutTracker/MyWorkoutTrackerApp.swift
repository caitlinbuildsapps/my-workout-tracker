//
//  MyWorkoutTrackerApp.swift
//  MyWorkoutTracker
//
//  Created by Caitlin on 6/19/26.
//

import SwiftData
import SwiftUI

@main
struct MyWorkoutTrackerApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: Workout.self)
    }
}

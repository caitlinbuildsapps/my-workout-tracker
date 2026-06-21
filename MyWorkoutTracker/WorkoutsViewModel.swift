//
//  WorkoutsViewModel.swift
//  MyWorkoutTracker
//
//  Created by Caitlin on 6/21/26.
//

import SwiftData
import SwiftUI

struct WorkoutsService {
    
    fileprivate func getWorkouts() {
        
    }
    
    fileprivate func saveWorkout(_ workout: Workout) {
        // save using API
    }
    
    fileprivate func removeWorkout(_ workout: Workout) {
        // remove using API
    }
    
    fileprivate func updateWorkout(_ workout: Workout) {
        // edit using API
    }
    
    fileprivate init() {}
}

// TODO: cache workouts locally for offline functionality, then save/load from API when online
struct WorkoutsViewModel {
    
    private let workoutsService = WorkoutsService()
    
    func getWorkouts() {
        workoutsService.getWorkouts()
    }
    
    func saveWorkout(_ workout: Workout) {
        workoutsService.saveWorkout(workout)
    }
    
    func removeWorkout(_ workout: Workout) {
        workoutsService.removeWorkout(workout)
    }
    
    func updateWorkout(_ workout: Workout) {
        workoutsService.updateWorkout(workout)
    }
}

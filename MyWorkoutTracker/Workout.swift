//
//  Workout.swift
//  MyWorkoutTracker
//
//  Created by Caitlin on 6/19/26.
//

import SwiftData

struct WorkoutDTO: Codable {
    let type: Workout.WorkoutType
    let duration: Int
}

@Model
class Workout {
    enum WorkoutType: String, Codable, CaseIterable {
        case strength, elliptical, treadmill, bike
    }
    
    // type of exercise
    private(set) var type: WorkoutType
    
    // duration in minutes
    private(set) var duration: Int
    
    init(dto: WorkoutDTO) {
        self.type = dto.type
        self.duration = dto.duration
    }
    
    func toDTO() -> WorkoutDTO {
        WorkoutDTO(type: type, duration: duration)
    }
}

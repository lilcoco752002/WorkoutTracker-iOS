import Foundation

struct Workout: Identifiable, Codable {
    let id: UUID
    var name: String
    var exercises: [Exercise]
    var date: Date
    var duration: Int // in minutes
    var isCompleted: Bool
    
    init(id: UUID = UUID(), name: String, exercises: [Exercise] = [], date: Date = Date(), duration: Int = 0, isCompleted: Bool = false) {
        self.id = id
        self.name = name
        self.exercises = exercises
        self.date = date
        self.duration = duration
        self.isCompleted = isCompleted
    }
}

struct Exercise: Identifiable, Codable {
    let id: UUID
    var name: String
    var sets: Int
    var reps: Int
    var weight: Double // in kg
    var isCompleted: Bool
    
    init(id: UUID = UUID(), name: String, sets: Int, reps: Int, weight: Double = 0, isCompleted: Bool = false) {
        self.id = id
        self.name = name
        self.sets = sets
        self.reps = reps
        self.weight = weight
        self.isCompleted = isCompleted
    }
}

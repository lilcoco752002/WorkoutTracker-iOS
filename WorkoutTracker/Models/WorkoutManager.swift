import Foundation

class WorkoutManager: ObservableObject {
    @Published var workouts: [Workout] = []
    
    private let saveKey = "SavedWorkouts"
    
    init() {
        loadWorkouts()
        
        // Add sample data if empty
        if workouts.isEmpty {
            addSampleData()
        }
    }
    
    // MARK: - CRUD Operations
    
    func addWorkout(_ workout: Workout) {
        workouts.append(workout)
        saveWorkouts()
    }
    
    func updateWorkout(_ workout: Workout) {
        if let index = workouts.firstIndex(where: { $0.id == workout.id }) {
            workouts[index] = workout
            saveWorkouts()
        }
    }
    
    func deleteWorkout(at offsets: IndexSet) {
        workouts.remove(atOffsets: offsets)
        saveWorkouts()
    }
    
    func toggleWorkoutCompletion(_ workout: Workout) {
        if let index = workouts.firstIndex(where: { $0.id == workout.id }) {
            workouts[index].isCompleted.toggle()
            saveWorkouts()
        }
    }
    
    // MARK: - Persistence
    
    private func saveWorkouts() {
        if let encoded = try? JSONEncoder().encode(workouts) {
            UserDefaults.standard.set(encoded, forKey: saveKey)
        }
    }
    
    private func loadWorkouts() {
        if let data = UserDefaults.standard.data(forKey: saveKey),
           let decoded = try? JSONDecoder().decode([Workout].self, from: data) {
            workouts = decoded
        }
    }
    
    // MARK: - Sample Data
    
    private func addSampleData() {
        let sampleWorkouts = [
            Workout(name: "Chest Day", exercises: [
                Exercise(name: "Bench Press", sets: 4, reps: 10, weight: 60),
                Exercise(name: "Incline Dumbbell Press", sets: 3, reps: 12, weight: 20),
                Exercise(name: "Cable Flyes", sets: 3, reps: 15, weight: 15),
                Exercise(name: "Push Ups", sets: 3, reps: 20)
            ], duration: 60),
            
            Workout(name: "Back Day", exercises: [
                Exercise(name: "Pull Ups", sets: 4, reps: 8),
                Exercise(name: "Barbell Rows", sets: 4, reps: 10, weight: 50),
                Exercise(name: "Lat Pulldown", sets: 3, reps: 12, weight: 45),
                Exercise(name: "Face Pulls", sets: 3, reps: 15, weight: 20)
            ], duration: 55),
            
            Workout(name: "Leg Day", exercises: [
                Exercise(name: "Squats", sets: 4, reps: 8, weight: 80),
                Exercise(name: "Leg Press", sets: 3, reps: 12, weight: 120),
                Exercise(name: "Romanian Deadlift", sets: 3, reps: 10, weight: 50),
                Exercise(name: "Leg Curls", sets: 3, reps: 15, weight: 30)
            ], duration: 65),
            
            Workout(name: "Shoulder Day", exercises: [
                Exercise(name: "Overhead Press", sets: 4, reps: 10, weight: 40),
                Exercise(name: "Lateral Raises", sets: 4, reps: 15, weight: 10),
                Exercise(name: "Front Raises", sets: 3, reps: 12, weight: 10),
                Exercise(name: "Rear Delt Flyes", sets: 3, reps: 15, weight: 8)
            ], duration: 45),
            
            Workout(name: "Arm Day", exercises: [
                Exercise(name: "Barbell Curls", sets: 4, reps: 12, weight: 25),
                Exercise(name: "Tricep Pushdowns", sets: 4, reps: 12, weight: 25),
                Exercise(name: "Hammer Curls", sets: 3, reps: 12, weight: 12),
                Exercise(name: "Skull Crushers", sets: 3, reps: 12, weight: 20)
            ], duration: 40)
        ]
        
        workouts = sampleWorkouts
        saveWorkouts()
    }
}

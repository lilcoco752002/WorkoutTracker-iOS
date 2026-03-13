import SwiftUI

struct WorkoutDetailView: View {
    @EnvironmentObject var workoutManager: WorkoutManager
    let workout: Workout
    
    var body: some View {
        List {
            Section {
                HStack {
                    Label("Duration", systemImage: "clock")
                    Spacer()
                    Text("\(workout.duration) minutes")
                        .foregroundColor(.secondary)
                }
                
                HStack {
                    Label("Status", systemImage: workout.isCompleted ? "checkmark.circle.fill" : "circle")
                    Spacer()
                    Text(workout.isCompleted ? "Completed" : "Not Started")
                        .foregroundColor(workout.isCompleted ? .green : .orange)
                }
            }
            
            Section("Exercises") {
                ForEach(workout.exercises) { exercise in
                    ExerciseRowView(exercise: exercise)
                }
            }
            
            Section {
                Button(action: {
                    workoutManager.toggleWorkoutCompletion(workout)
                }) {
                    HStack {
                        Spacer()
                        Label(
                            workout.isCompleted ? "Mark as Incomplete" : "Mark as Complete",
                            systemImage: workout.isCompleted ? "xmark.circle" : "checkmark.circle"
                        )
                        .font(.headline)
                        Spacer()
                    }
                }
                .foregroundColor(workout.isCompleted ? .orange : .green)
            }
        }
        .navigationTitle(workout.name)
        .navigationBarTitleDisplayMode(.large)
    }
}

struct ExerciseRowView: View {
    let exercise: Exercise
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(exercise.name)
                .font(.headline)
            
            HStack(spacing: 16) {
                Label("\(exercise.sets) sets", systemImage: "repeat")
                Label("\(exercise.reps) reps", systemImage: "number")
                
                if exercise.weight > 0 {
                    Label("\(String(format: "%.1f", exercise.weight)) kg", systemImage: "scalemass")
                }
            }
            .font(.subheadline)
            .foregroundColor(.secondary)
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    NavigationStack {
        WorkoutDetailView(workout: Workout(
            name: "Chest Day",
            exercises: [
                Exercise(name: "Bench Press", sets: 4, reps: 10, weight: 60),
                Exercise(name: "Incline Press", sets: 3, reps: 12, weight: 20)
            ],
            duration: 60
        ))
        .environmentObject(WorkoutManager())
    }
}

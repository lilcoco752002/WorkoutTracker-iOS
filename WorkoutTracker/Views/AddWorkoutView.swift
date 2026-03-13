import SwiftUI

struct AddWorkoutView: View {
    @EnvironmentObject var workoutManager: WorkoutManager
    @Environment(\.dismiss) var dismiss
    
    @State private var workoutName = ""
    @State private var duration = 45
    @State private var exercises: [Exercise] = []
    @State private var showingAddExercise = false
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Workout Info") {
                    TextField("Workout Name", text: $workoutName)
                    
                    Stepper("Duration: \(duration) min", value: $duration, in: 15...180, step: 5)
                }
                
                Section("Exercises (\(exercises.count))") {
                    ForEach(exercises) { exercise in
                        VStack(alignment: .leading) {
                            Text(exercise.name)
                                .font(.headline)
                            Text("\(exercise.sets) sets × \(exercise.reps) reps")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                    .onDelete(perform: deleteExercise)
                    
                    Button(action: { showingAddExercise = true }) {
                        Label("Add Exercise", systemImage: "plus.circle")
                    }
                }
            }
            .navigationTitle("New Workout")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        saveWorkout()
                    }
                    .disabled(workoutName.isEmpty || exercises.isEmpty)
                    .fontWeight(.semibold)
                }
            }
            .sheet(isPresented: $showingAddExercise) {
                AddExerciseView { exercise in
                    exercises.append(exercise)
                }
            }
        }
    }
    
    private func deleteExercise(at offsets: IndexSet) {
        exercises.remove(atOffsets: offsets)
    }
    
    private func saveWorkout() {
        let newWorkout = Workout(
            name: workoutName,
            exercises: exercises,
            duration: duration
        )
        workoutManager.addWorkout(newWorkout)
        dismiss()
    }
}

struct AddExerciseView: View {
    @Environment(\.dismiss) var dismiss
    
    @State private var exerciseName = ""
    @State private var sets = 3
    @State private var reps = 10
    @State private var weight: Double = 0
    
    let onSave: (Exercise) -> Void
    
    var body: some View {
        NavigationStack {
            Form {
                TextField("Exercise Name", text: $exerciseName)
                
                Stepper("Sets: \(sets)", value: $sets, in: 1...10)
                Stepper("Reps: \(reps)", value: $reps, in: 1...50)
                
                HStack {
                    Text("Weight (kg)")
                    Spacer()
                    TextField("0", value: $weight, format: .number)
                        .keyboardType(.decimalPad)
                        .multilineTextAlignment(.trailing)
                        .frame(width: 80)
                }
            }
            .navigationTitle("Add Exercise")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Add") {
                        let exercise = Exercise(
                            name: exerciseName,
                            sets: sets,
                            reps: reps,
                            weight: weight
                        )
                        onSave(exercise)
                        dismiss()
                    }
                    .disabled(exerciseName.isEmpty)
                    .fontWeight(.semibold)
                }
            }
        }
    }
}

#Preview {
    AddWorkoutView()
        .environmentObject(WorkoutManager())
}

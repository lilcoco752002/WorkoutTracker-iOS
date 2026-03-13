import SwiftUI

struct StatsView: View {
    @EnvironmentObject var workoutManager: WorkoutManager
    
    var completedWorkouts: Int {
        workoutManager.workouts.filter { $0.isCompleted }.count
    }
    
    var totalWorkouts: Int {
        workoutManager.workouts.count
    }
    
    var totalExercises: Int {
        workoutManager.workouts.reduce(0) { $0 + $1.exercises.count }
    }
    
    var totalDuration: Int {
        workoutManager.workouts.reduce(0) { $0 + $1.duration }
    }
    
    var completionRate: Double {
        guard totalWorkouts > 0 else { return 0 }
        return Double(completedWorkouts) / Double(totalWorkouts) * 100
    }
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    // Completion Progress
                    VStack(spacing: 12) {
                        Text("Workout Completion")
                            .font(.headline)
                        
                        ZStack {
                            Circle()
                                .stroke(Color.gray.opacity(0.3), lineWidth: 20)
                            
                            Circle()
                                .trim(from: 0, to: completionRate / 100)
                                .stroke(Color.blue, style: StrokeStyle(lineWidth: 20, lineCap: .round))
                                .rotationEffect(.degrees(-90))
                                .animation(.easeInOut, value: completionRate)
                            
                            VStack {
                                Text("\(Int(completionRate))%")
                                    .font(.largeTitle)
                                    .fontWeight(.bold)
                                Text("Complete")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                        }
                        .frame(width: 150, height: 150)
                        .padding()
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(16)
                    
                    // Stats Grid
                    LazyVGrid(columns: [
                        GridItem(.flexible()),
                        GridItem(.flexible())
                    ], spacing: 16) {
                        StatCard(
                            title: "Total Workouts",
                            value: "\(totalWorkouts)",
                            icon: "dumbbell.fill",
                            color: .blue
                        )
                        
                        StatCard(
                            title: "Completed",
                            value: "\(completedWorkouts)",
                            icon: "checkmark.circle.fill",
                            color: .green
                        )
                        
                        StatCard(
                            title: "Exercises",
                            value: "\(totalExercises)",
                            icon: "figure.strengthtraining.traditional",
                            color: .orange
                        )
                        
                        StatCard(
                            title: "Total Time",
                            value: "\(totalDuration) min",
                            icon: "clock.fill",
                            color: .purple
                        )
                    }
                }
                .padding()
            }
            .navigationTitle("Statistics")
        }
    }
}

struct StatCard: View {
    let title: String
    let value: String
    let icon: String
    let color: Color
    
    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: icon)
                .font(.title)
                .foregroundColor(color)
            
            Text(value)
                .font(.title2)
                .fontWeight(.bold)
            
            Text(title)
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

#Preview {
    StatsView()
        .environmentObject(WorkoutManager())
}

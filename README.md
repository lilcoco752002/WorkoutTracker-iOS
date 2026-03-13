# WorkoutTracker - iOS Fitness App

A simple workout tracking app built with **Swift** and **SwiftUI** for iOS.

## 📱 Features

- **Workout List**: View all your workouts with exercise count and duration
- **Workout Details**: See detailed information about each workout including all exercises
- **Add Workouts**: Create custom workouts with multiple exercises
- **Statistics Dashboard**: Track your progress with visual stats
- **Profile & Settings**: Customize app preferences

## 🛠 Technologies Used

- **Swift 5.9+**
- **SwiftUI** - Modern declarative UI framework
- **MVVM Architecture** - Clean separation of concerns
- **UserDefaults** - Local data persistence
- **SF Symbols** - Native iOS icons

## 📂 Project Structure

```
WorkoutTracker/
├── WorkoutTrackerApp.swift    # App entry point
├── Models/
│   ├── Workout.swift          # Data models
│   └── WorkoutManager.swift   # Business logic & data management
├── Views/
│   ├── ContentView.swift      # Main tab view
│   ├── WorkoutListView.swift  # List of workouts
│   ├── WorkoutDetailView.swift# Workout details
│   ├── AddWorkoutView.swift   # Add new workout
│   ├── StatsView.swift        # Statistics dashboard
│   └── ProfileView.swift      # User profile & settings
└── Assets.xcassets/           # App icons & colors
```

## 🚀 Getting Started

### Requirements

- macOS with Xcode 15.0+
- iOS 17.0+ deployment target
- Swift 5.9+

### Installation

1. Clone this repository
2. Open `WorkoutTracker.xcodeproj` in Xcode
3. Select your target device/simulator
4. Press `Cmd + R` to build and run

## 📖 Key Concepts Demonstrated

This project demonstrates several important iOS development concepts:

1. **SwiftUI Fundamentals**
   - Views, Modifiers, State management
   - Navigation with NavigationStack
   - Lists and Forms
   - Sheet presentations

2. **Data Management**
   - ObservableObject and @Published
   - EnvironmentObject for dependency injection
   - Codable for data serialization
   - UserDefaults for persistence

3. **Modern Swift Features**
   - Structs and Classes
   - Protocols (Identifiable, Codable)
   - Closures and higher-order functions

4. **UI/UX Patterns**
   - Tab-based navigation
   - Master-detail flow
   - Pull-to-refresh capable lists
   - Responsive layouts

## 📝 Skills Highlighted for iOS Intern Position

- ✅ Basic knowledge of Swift programming
- ✅ Understanding of iOS app architecture (MVVM)
- ✅ Experience with SwiftUI framework
- ✅ Data persistence with UserDefaults
- ✅ Clean code organization
- ✅ Modern iOS development practices

## 🔮 Future Improvements

- [ ] Core Data integration for better data management
- [ ] HealthKit integration
- [ ] Workout history and calendar view
- [ ] Exercise library with categories
- [ ] Rest timer during workouts
- [ ] iCloud sync
- [ ] Widget support

## 👤 Author

Your Name - iOS Developer Intern Candidate

## 📄 License

This project is for educational and portfolio purposes.

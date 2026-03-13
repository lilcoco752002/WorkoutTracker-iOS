import SwiftUI

struct ProfileView: View {
    @State private var userName = "Fitness User"
    @State private var showingEditProfile = false
    
    var body: some View {
        NavigationStack {
            List {
                // Profile Header
                Section {
                    HStack(spacing: 16) {
                        Image(systemName: "person.circle.fill")
                            .font(.system(size: 60))
                            .foregroundColor(.blue)
                        
                        VStack(alignment: .leading, spacing: 4) {
                            Text(userName)
                                .font(.title2)
                                .fontWeight(.semibold)
                            
                            Text("Fitness Enthusiast")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                    }
                    .padding(.vertical, 8)
                }
                
                // Settings
                Section("Settings") {
                    NavigationLink {
                        NotificationSettingsView()
                    } label: {
                        Label("Notifications", systemImage: "bell.fill")
                    }
                    
                    NavigationLink {
                        AppearanceSettingsView()
                    } label: {
                        Label("Appearance", systemImage: "paintbrush.fill")
                    }
                    
                    NavigationLink {
                        UnitsSettingsView()
                    } label: {
                        Label("Units", systemImage: "scalemass.fill")
                    }
                }
                
                // About
                Section("About") {
                    HStack {
                        Label("Version", systemImage: "info.circle.fill")
                        Spacer()
                        Text("1.0.0")
                            .foregroundColor(.secondary)
                    }
                    
                    NavigationLink {
                        PrivacyPolicyView()
                    } label: {
                        Label("Privacy Policy", systemImage: "hand.raised.fill")
                    }
                    
                    NavigationLink {
                        TermsOfServiceView()
                    } label: {
                        Label("Terms of Service", systemImage: "doc.text.fill")
                    }
                }
                
                // Actions
                Section {
                    Button(action: {
                        // Share app action
                    }) {
                        Label("Share App", systemImage: "square.and.arrow.up")
                    }
                    
                    Button(action: {
                        // Rate app action
                    }) {
                        Label("Rate App", systemImage: "star.fill")
                    }
                }
            }
            .navigationTitle("Profile")
        }
    }
}

// MARK: - Settings Views

struct NotificationSettingsView: View {
    @State private var workoutReminders = true
    @State private var dailyGoals = false
    @State private var weeklyReport = true
    
    var body: some View {
        Form {
            Toggle("Workout Reminders", isOn: $workoutReminders)
            Toggle("Daily Goals", isOn: $dailyGoals)
            Toggle("Weekly Report", isOn: $weeklyReport)
        }
        .navigationTitle("Notifications")
    }
}

struct AppearanceSettingsView: View {
    @State private var selectedTheme = 0
    let themes = ["System", "Light", "Dark"]
    
    var body: some View {
        Form {
            Picker("Theme", selection: $selectedTheme) {
                ForEach(0..<themes.count, id: \.self) { index in
                    Text(themes[index])
                }
            }
            .pickerStyle(.segmented)
        }
        .navigationTitle("Appearance")
    }
}

struct UnitsSettingsView: View {
    @State private var weightUnit = 0
    let weightUnits = ["Kilograms (kg)", "Pounds (lbs)"]
    
    var body: some View {
        Form {
            Picker("Weight Unit", selection: $weightUnit) {
                ForEach(0..<weightUnits.count, id: \.self) { index in
                    Text(weightUnits[index])
                }
            }
        }
        .navigationTitle("Units")
    }
}

struct PrivacyPolicyView: View {
    var body: some View {
        ScrollView {
            Text("Privacy Policy\n\nYour privacy is important to us. This workout tracking app stores all your data locally on your device. We do not collect, store, or share any personal information with third parties.\n\nAll workout data is stored using UserDefaults on your device and is not transmitted to any external servers.")
                .padding()
        }
        .navigationTitle("Privacy Policy")
    }
}

struct TermsOfServiceView: View {
    var body: some View {
        ScrollView {
            Text("Terms of Service\n\nBy using this app, you agree to use it for personal fitness tracking purposes only. The app provides workout tracking functionality as-is without any warranties.\n\nAlways consult with a healthcare professional before starting any new exercise program.")
                .padding()
        }
        .navigationTitle("Terms of Service")
    }
}

#Preview {
    ProfileView()
}

//
//  ProfileView.swift
//  IphoneApp_SwiftUI
//
//  Created by Kiranmai Sana on 01/02/26.
//
import SwiftUI
import Foundation

// MARK: - Profile Screen
struct SettingView: View {
    var username: String
    var email: String
    @State private var pushnotification = false
    
    var body: some View {
        VStack {
            Text("Setting")
                .font(.largeTitle).bold()
                .padding(.bottom, 50)
            
            Rectangle()
                .frame(height: 1)
                .padding()
            HStack {
                Image(systemName: "person.crop.circle.fill")
                
                NavigationLink(destination: ProfileDetailView(username: username, email: email)) {
                    Text("User profile")
                        .font(.title3).bold()
                        .foregroundColor(.black)
                    Spacer()
                    Image(systemName: "chevron.right")
                        .foregroundColor(.gray)
                }
            }
            .padding()
            .background(Color.white) // Ensure background is white for the whole row
            Rectangle()
                .frame(height: 1)
                .padding(.horizontal) // Apply padding horizontally to the separator
            
            HStack {
                Image(systemName: "lock.fill")
                NavigationLink(destination: ChangePasswordDetailView()){
                    
                    Text("Change password")
                        .font(.title3).bold()
                        .foregroundColor(.black)
                    Spacer()
                    Image(systemName: "chevron.right")
                        .foregroundColor(.gray)
                }
            }
            .padding()
            .background(Color.white) // Ensure background is white for the whole row
            Rectangle()
                .frame(height: 1)
                .padding(.horizontal) // Apply padding horizontally to the separator
            
            HStack {
                Image(systemName: "questionmark.circle.fill") // Leading icon for FAQs
                    .foregroundColor(.purple) // Example color
                Button(action: {
                }) {
                    Text("FAQs")
                        .font(.title3).bold()
                        .foregroundColor(.black)
                    Spacer()
                    Image(systemName: "chevron.right")
                        .foregroundColor(.gray)
                }
            }
            .padding()
            .background(Color.white)
            Rectangle()
                .frame(height: 1)
                .padding(.horizontal)
            
            //push notification
            HStack() {
                Image(systemName: "bell.and.waves.left.and.right")
                Text("Notification")
                    .font(.title3).bold()
                    .foregroundColor(.black)
                //                Toggle(isOn: $pushnotification) {
                //                    scheduleAlarm()
                ////                    Text("Vibrate on Ring")
                //                }
                Toggle(isOn: $pushnotification) {
//                    Text("Enable Alarm Notification")
                }
                .onChange(of: pushnotification) { newValue in
                    if newValue {
                        scheduleAlarm()
                    } else {
                        cancelAlarm()
                    }
                }
                .onAppear {
                    // Ask for notification permission when the view loads
                    UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound, .badge]) { granted, error in
                        if granted {
                            print("Notification permission granted")
                        } else {
                            print("Permission denied: \(String(describing: error))")
                        }
                    }
                }
            }
            .padding()
            .background(Color.white)
            Rectangle()
                .frame(height: 1)
                .padding(.horizontal)
            
            HStack {
                Button(action: {
                }) {
                    Text("Log out")
                        .font(.title3).bold()
                        .foregroundColor(.red)
                    Spacer()
                    Image(systemName: "arrow.right.square.fill")
                        .foregroundColor(.gray)
                }
            }
            .padding()
            .background(Color.white) // Ensure background is white for the whole row
            Rectangle()
                .frame(height: 1)
                .padding(.horizontal) // Apply padding horizontally to the separator
            Spacer()
        }
        .navigationTitle("Setting")
    }
    // MARK: - Alarm Scheduling
func scheduleAlarm() {
        let content = UNMutableNotificationContent()
        content.title = "Wake Up!"
        content.body = "Time to start your day"
        content.sound = UNNotificationSound.defaultCritical

        // Trigger after 60 seconds (for demo)
        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 60, repeats: true)

        let request = UNNotificationRequest(identifier: "repeatAlarm", content: content, trigger: trigger)

        UNUserNotificationCenter.current().add(request)
    }

    // MARK: - Cancel Alarm
func cancelAlarm() {
        UNUserNotificationCenter.current().removePendingNotificationRequests(withIdentifiers: ["alarm"])
        print("Alarm cancelled")
    }
}






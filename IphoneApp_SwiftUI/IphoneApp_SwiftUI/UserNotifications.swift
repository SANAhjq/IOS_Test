//
//  UserNotifications.swift
//  IphoneApp_SwiftUI
//
//  Created by Kiranmai Sana on 08/02/26.
//

import UserNotifications

func scheduleAlarm() {
    let content = UNMutableNotificationContent()
    content.title = "Wake Up!"
    content.body = "Time to start your day"
    content.sound = UNNotificationSound.defaultCritical

    // Trigger at a specific time (e.g., 7:00 AM)
    var dateComponents = DateComponents()
    dateComponents.hour = 7
    dateComponents.minute = 0

    let trigger = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: true)

    let request = UNNotificationRequest(identifier: "morningAlarm", content: content, trigger: trigger)

    UNUserNotificationCenter.current().add(request)
}



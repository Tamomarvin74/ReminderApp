// ReminderViewModel.swift
import Foundation
import UserNotifications
import CoreLocation
import SwiftUI

@MainActor
class ReminderViewModel: ObservableObject {
    @Published var reminders: [Reminder] = []
    @Published var title: String = ""
    @Published var date: Date = Date()
    @Published var selectedCoordinate: CLLocationCoordinate2D? = nil
    @Published var alertMessage: String? = nil

    func addReminder() {
        let now = Date()
        let trimmed = title.trimmingCharacters(in: .whitespacesAndNewlines)

        guard !trimmed.isEmpty else {
            alertMessage = "Please enter a reminder title."
            return
        }

        guard date > now else {
            alertMessage = "Please choose a future date and time."
            return
        }

        let newReminder = Reminder(
            title: trimmed,
            date: date,
            latitude: selectedCoordinate?.latitude,
            longitude: selectedCoordinate?.longitude
        )

        reminders.append(newReminder)
        
         scheduleNotification(for: newReminder)

         if let lat = newReminder.latitude, let lon = newReminder.longitude {
            scheduleLocationNotification(for: newReminder, lat: lat, lon: lon)
        }

        title = ""
        selectedCoordinate = nil
    }
    
    func scheduleLocationNotification(for reminder: Reminder, lat: Double, lon: Double) {
        let content = UNMutableNotificationContent()
        content.title = "📍 Location Reminder"
        content.body = reminder.title
        content.sound = .default

        let center = CLLocationCoordinate2D(latitude: lat, longitude: lon)
        let region = CLCircularRegion(center: center, radius: reminder.radius, identifier: reminder.id.uuidString)
        region.notifyOnEntry = true
        region.notifyOnExit = false    

        let trigger = UNLocationNotificationTrigger(region: region, repeats: false)

        let request = UNNotificationRequest(identifier: "\(reminder.id.uuidString)-location",
                                            content: content,
                                            trigger: trigger)

        UNUserNotificationCenter.current().add(request) { error in
            if let error = error {
                print("Failed to schedule location notification:", error.localizedDescription)
            } else {
                print("✅ Location notification scheduled at lat:\(lat), lon:\(lon)")
            }
        }
    }


     func scheduleNotification(for reminder: Reminder) {
        let content = UNMutableNotificationContent()
        content.title = "Waspito Reminder"
        content.body = reminder.title
        content.sound = .default

        let triggerDate = Calendar.current.dateComponents([.year, .month, .day, .hour, .minute, .second],
                                                          from: reminder.date)
        let trigger = UNCalendarNotificationTrigger(dateMatching: triggerDate, repeats: false)

        let request = UNNotificationRequest(identifier: reminder.id.uuidString,
                                            content: content,
                                            trigger: trigger)

        UNUserNotificationCenter.current().add(request) { error in
            if let error = error {
                print("Failed to schedule notification:", error.localizedDescription)
            } else {
                print("Scheduled notification for:", reminder.title, "at", reminder.date)
            }
        }
    }
}


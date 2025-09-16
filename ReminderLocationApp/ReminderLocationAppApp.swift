 
//  Created by Tamo Marvin Achiri on 9/14/25.

import SwiftUI
import UserNotifications

 class NotificationDelegate: NSObject, UNUserNotificationCenterDelegate {
    func userNotificationCenter(
        _ center: UNUserNotificationCenter,
        willPresent notification: UNNotification,
        withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void
    ) {
        completionHandler([.banner, .sound])
    }
}

 class NotificationManager: ObservableObject {
    @Published var showSettingsAlert = false
    
    private let center = UNUserNotificationCenter.current()
    private let delegate = NotificationDelegate()
    
    init() {
        center.delegate = delegate
        checkAuthorization()
    }
    
    func checkAuthorization() {
        center.getNotificationSettings { settings in
            switch settings.authorizationStatus {
            case .notDetermined:
                self.requestPermission()
            case .denied:
                DispatchQueue.main.async {
                    self.showSettingsAlert = true
                }
            case .authorized, .provisional, .ephemeral:
                break
            @unknown default:
                break
            }
        }
    }
    
    private func requestPermission() {
        center.requestAuthorization(options: [.alert, .sound, .badge]) { granted, error in
            if let error = error {
                print("Notification permission error:", error.localizedDescription)
            } else {
                print("Notification permission granted:", granted)
            }
        }
    }
    
    func openAppSettings() {
        if let url = URL(string: UIApplication.openSettingsURLString),
           UIApplication.shared.canOpenURL(url) {
            UIApplication.shared.open(url, options: [:], completionHandler: nil)
        }
    }
}

 @main
struct ReminderLocationAppApp: App {
    @StateObject private var notificationManager = NotificationManager()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(notificationManager)
                .alert("Notifications Disabled",
                       isPresented: $notificationManager.showSettingsAlert) {
                    Button("Go to Settings") {
                        notificationManager.openAppSettings()
                    }
                    Button("Cancel", role: .cancel) { }
                } message: {
                    Text("To receive reminders, please enable notifications in Settings.")
                }
        }
    }
}


# 📌 Reminder Location App

A SwiftUI iOS application that allows users to **pick a location on a map**, **set a future date/time**, and receive a **local notification** when the reminder time is reached.  
This project combines **MapKit**, **Core Location**, and **UserNotifications** to create a location-based reminder app.

---

## 🚀 Features
- 🗺️ Pick a location on an interactive map.  
- 📅 Choose a future date and time for the reminder.  
- 🔔 Schedule local notifications that appear at the top of the screen (just like SMS/iMessage notifications).  
- 📍 Display and update the user’s current location.  
- ✅ Simple and user-friendly SwiftUI interface.  

---

## 🛠️ Tech Stack
- **Swift 5 / SwiftUI**
- **MapKit** (for displaying maps and user location)
- **Core Location** (for handling location services & permissions)
- **UserNotifications** (for local notifications)

---

## 📷 How It Works
1. The user opens the app and grants location & notification permissions.  
2. A map is displayed where the user can select a location.  
3. The user chooses a future date and time for the reminder.  
4. When the scheduled time arrives, the app delivers a notification at the top of the screen — even if the app is not open.  

---

## 🏗️ How to Run
1. Clone this repository:  
   ```bash
   git clone https://github.com/your-username/ReminderApp.git
   cd ReminderApp

   
2. Open the project in Xcode.  
3. Go to Signing & Capabilities → Select your development team.  
4. In Info.plist, ensure these keys exist:

<key>NSLocationWhenInUseUsageDescription</key>
<string>Needed to show your current location and let you pick reminder locations.</string>
<key>NSUserNotificationUsageDescription</key>
<string>Needed to send you reminder alerts.</string>


Run the app on a real iOS device (simulator won’t always trigger notifications properly).  
## 🧩 Challenges Faced
  Building this project was a journey full of learning. Some of the main challenges included:

- **Location Permissions**  
iOS strictly enforces location permissions. At first, the app failed to fetch the user’s location because I hadn’t added the correct Info.plist keys. Learning how to request permissions correctly was crucial.

- **Notifications Not Appearing**  
Notifications didn’t show at first, even though they were being scheduled. I had to learn that iOS requires explicit user permission for notifications, and that the simulator doesn’t always display them like a real device.

- **Thread & Background Errors**  
Encountered errors like Invalid parameter not satisfying: !stayUp... when dealing with location in background mode. This taught me how iOS handles background location services differently.

- **Combining Maps with Notifications**
Getting MapKit (for location) and UserNotifications (for scheduling reminders) to work together required understanding how data flows between SwiftUI views and UIKit’s MKMapView.  
## 📖 Lessons Learned

- How to integrate MapKit in SwiftUI using UIViewRepresentable.

- How to manage location permissions and handle errors.

- How to schedule and test local notifications.

- The importance of debugging Info.plist configuration for iOS permissions.  
### 🤝 Contributing

Pull requests are welcome! If you’d like to suggest new features (e.g., recurring reminders, region-based geofencing), feel free to open an issue.  
### 👨‍💻 Author

Tamo Marvin Achiri
Developer & Computer Engineer

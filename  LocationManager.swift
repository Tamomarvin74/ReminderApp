//
//   LocationManager.swift
//  ReminderLocationApp
//
//  Created by Tamo Marvin Achiri   on 9/14/25.
//

 import Foundation
import CoreLocation
import SwiftUI

class LocationManager: NSObject, ObservableObject, CLLocationManagerDelegate {
    private let manager = CLLocationManager()

    @Published var userLocation: CLLocationCoordinate2D?

    override init() {
        super.init()
        manager.delegate = self

         manager.requestWhenInUseAuthorization()

         manager.startUpdatingLocation()
    }

     func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        let status = manager.authorizationStatus

        switch status {
        case .authorizedAlways:
 
            enableBackgroundUpdatesIfPossible()
        case .authorizedWhenInUse:
 
            break
        case .denied, .restricted, .notDetermined:
            break
        @unknown default:
            break
        }
    }

     func requestAlwaysAuthorizationIfPossible() {
        #if targetEnvironment(simulator)
        // Simulator: avoid calling requestAlwaysAuthorization — it may behave inconsistently.
        print("Simulator: skipping requestAlwaysAuthorization()")
        #else
         if manager.authorizationStatus == .authorizedWhenInUse {
             if Bundle.main.object(forInfoDictionaryKey: "NSLocationAlwaysAndWhenInUseUsageDescription") != nil {
                manager.requestAlwaysAuthorization()
            } else {
                print("Add NSLocationAlwaysAndWhenInUseUsageDescription to Info.plist before requesting Always")
            }
        } else {
            print("Request WhenInUse first then call this method (or open Settings).")
        }
        #endif
    }

     private func enableBackgroundUpdatesIfPossible() {
        #if targetEnvironment(simulator)
        print("Simulator: skipping enables for background updates")
        #else
         guard Bundle.main.object(forInfoDictionaryKey: "NSLocationAlwaysAndWhenInUseUsageDescription") != nil else {
            print("Missing NSLocationAlwaysAndWhenInUseUsageDescription in Info.plist")
            return
        }

         manager.allowsBackgroundLocationUpdates = true
        manager.pausesLocationUpdatesAutomatically = false
        print("Background location updates enabled")
        #endif
    }

     func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        if let location = locations.last {
            DispatchQueue.main.async {
                self.userLocation = location.coordinate
            }
        }
    }

     func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        print("Location manager error:", error.localizedDescription)
    }
}


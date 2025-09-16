//
//   Reminder.swift
//  ReminderLocationApp
//
//  Created by Tamo Marvin Achiri   on 9/14/25.
//

import Foundation
import CoreLocation

struct Reminder: Identifiable, Codable {
    var id = UUID()
    var title: String
    var date: Date
    var latitude: Double?
    var longitude: Double?
    var radius: Double = 100  
}



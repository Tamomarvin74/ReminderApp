//
//  SymtomModels.swift
//  ReminderLocationApp
//
//  Created by Tamo Marvin Achiri   on 9/14/25.
//

import Foundation

struct SymptomCheckInput: Codable {
    var age: Int
    var gender: String
    var symptoms: String
}

struct SymptomCheckResult: Codable {
    var suggestion: String
    var severity: String
    var recommendedSpecialty: String
}


//
//  ProfileModels.swift
//  TamailaPersonal
//
//  Created by Tamaila Jackson on 11/18/25.
//
// ProfileModels.swift
import SwiftUI

enum ProfileTab: String, CaseIterable {
    case overview = "Overview"
    case friends  = "Friends"
}

// MARK: - Friend model
struct Friend: Identifiable {
    let id = UUID()
    let name: String
    let username: String
}

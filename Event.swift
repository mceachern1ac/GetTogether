//
//  Event.swift
//  AubriPersonalCopy
//
//  Created by Aubri McEachern on 11/13/25.
//

import Foundation

struct Event: Identifiable {
    let id = UUID()

    // Core fields used across views (required)
    let title: String
    let date: Date
    let location: String
    let distance: Double

    // Optional/extended fields for feed richness
    let handle: String?
    let businessName: String?
    let likes: Int
    let comments: Int
    let interested: Int
    let shares: Int

    // Image asset name (omit extension in code)
    let imageName: String?

    // If you want a memberwise initializer with defaults for optional/extended fields:
    init(
        title: String,
        date: Date,
        location: String,
        distance: Double,
        handle: String? = nil,
        businessName: String? = nil,
        likes: Int = 0,
        comments: Int = 0,
        interested: Int = 0,
        shares: Int = 0,
        imageName: String? = nil
    ) {
        self.title = title
        self.date = date
        self.location = location
        self.distance = distance
        self.handle = handle
        self.businessName = businessName
        self.likes = likes
        self.comments = comments
        self.interested = interested
        self.shares = shares
        self.imageName = imageName
    }
}

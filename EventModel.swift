//
//  EventModel.swift
//  AubriPersonalCopy
//
//  Created by Aubri McEachern on 11/11/25.
//

import SwiftUI

struct AppEvent {
    let date: Date
    let title: String
    let description: String
    let image: Image?
    let address: String
    let handle: String   // NEW// NEW (optional for now)
}

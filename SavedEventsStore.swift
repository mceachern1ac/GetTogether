//
//  SavedEventsStore.swift
//  AubriPersonalCopy
//
//  Created by Aubri McEachern on 11/13/25.
//
import SwiftUI
import Foundation
import Combine

class SavedEventsStore: ObservableObject {
    @Published var savedEvents: [Event] = []

    func toggleSave(event: Event) {
        if let index = savedEvents.firstIndex(where: { $0.id == event.id }) {
            savedEvents.remove(at: index)
        } else {
            savedEvents.append(event)
        }
    }

    func isSaved(event: Event) -> Bool {
        savedEvents.contains(where: { $0.id == event.id })
    }
}


//
//  GridView.swift
//  AubriPersonalCopy
//
//  Created by Aubri McEachern on 11/13/25.
//
// Created by Aubri McEachern on 11/13/25.
//

import SwiftUI

struct GridView: View {
    @EnvironmentObject var savedEventsStore: SavedEventsStore

    var body: some View {
        VStack {
            Text("Saved Events")
                .font(.largeTitle)
                .padding(.top)

            if savedEventsStore.savedEvents.isEmpty {
                Text("No saved events yet.")
                    .foregroundColor(.gray)
                    .padding()
            } else {
                ScrollView {
                    VStack(spacing: 12) {
                        ForEach(savedEventsStore.savedEvents) { event in
                            FeedItemView(event: event)
                        }
                    }
                    .padding()
                }
            }
        }
        .navigationTitle("Saved Events")
        .navigationBarTitleDisplayMode(.inline)
    }
}

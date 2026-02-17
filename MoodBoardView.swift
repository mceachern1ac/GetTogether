//
//  MoodBoardView.swift
//  TamailaPersonal
//
//  Created by Tamaila Jackson on 11/18/25.
//
import SwiftUI

struct MoodBoardView: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 16) {

                Text("Mood Board")
                    .font(.title2.bold())
                    .padding(.top)

                Text("Add photos, colors, and vibes related to events you enjoy.")
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                // Temporary placeholder grid
                LazyVGrid(columns: [GridItem(.flexible()),
                                    GridItem(.flexible()),
                                    GridItem(.flexible())],
                          spacing: 12) {

                    ForEach(0..<9) { _ in
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color.purple.opacity(0.15))
                            .frame(height: 100)
                    }
                }
                .padding(.horizontal)
            }
        }
        .background(Color.appBackground.ignoresSafeArea())
    }
}

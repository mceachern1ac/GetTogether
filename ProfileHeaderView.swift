//
//  ProfileHeaderView.swift
//  TamailaPersonal
//
//  Created by Tamaila Jackson on 11/18/25.
//
import SwiftUI

struct ProfileHeaderView: View {
    var body: some View {
        ZStack(alignment: .bottomLeading) {
            // PURPLE FROSTED BANNER – full width
            Rectangle()
                .fill(Color.deepPurple)          // purple tint
                .frame(height: 170)
                .background(.ultraThinMaterial)            // frosty look
                .ignoresSafeArea(edges: .horizontal)       // touch the sides

            // CONTENT ON TOP OF THE BANNER
            HStack(spacing: 16) {
                // Avatar
                Image("GenericAvatar1")   // change if your asset has another name
                    .resizable()
                    .scaledToFill()
                    .frame(width: 72, height: 72)
                    .clipShape(Circle())
                    .overlay(
                        Circle()
                            .stroke(Color.white.opacity(0.7), lineWidth: 2)
                    )

                // Text
                VStack(alignment: .leading, spacing: 4) {
                    Text("Tia Davis")
                        .font(.headline)
                        .foregroundColor(.white)

                    Text("@tia_events")
                        .font(.subheadline)
                        .foregroundColor(.white.opacity(0.8))

                    Text("Loves concerts, food festivals, and cozy game nights.")
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.85))
                        .lineLimit(2)
                }

                Spacer()
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 20)
        }
    }
}

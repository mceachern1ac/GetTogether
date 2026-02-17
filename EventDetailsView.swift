//
//  EventDetailsView.swift
//  Swift UI Intro
//
//  Created by Aubri McEachern on 10/28/25.
//

import SwiftUI

struct EventDetailPage: View {
    let event: Event

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                // Header
                HStack {
                    Circle()
                        .fill(Color.gray.opacity(0.3))
                        .frame(width: 40, height: 40)
                        .overlay(Text(String(event.title.prefix(1))).foregroundColor(.black))
                    VStack(alignment: .leading) {
                        Text(event.handle ?? event.businessName ?? "")
                            .bold()
                        Text(event.businessName ?? "")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    }
                    Spacer()
                    Image(systemName: "ellipsis")
                }

                // Event image
                if let name = event.imageName, !name.isEmpty {
                    Image(name)
                        .resizable()
                        .scaledToFill()
                        .frame(height: 160)
                        .clipped()
                        .cornerRadius(12)
                } else {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.gray.opacity(0.2))
                        .frame(height: 160)
                }

                // Event details
                Text(event.title)
                    .font(.title)
                    .bold()
                Text(event.location)
                    .font(.subheadline)
                    .foregroundColor(.gray)
                Text("Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor.")
                    .font(.footnote)
                    .foregroundColor(.gray)

                // Stats
                HStack(spacing: 20) {
                    Label("\(event.likes)", systemImage: "heart")
                    Label("\(event.comments)", systemImage: "bubble.left")
                    Label("\(event.interested)", systemImage: "plus")
                    Label("\(event.shares)", systemImage: "bookmark")
                }
                .font(.footnote)
                .foregroundColor(.purple)

                // Tags (static text for now)
                HStack(spacing: 8) {
                    Text("Wheelchair Accessible")
                        .font(.caption)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .background(Color.gray.opacity(0.15))
                        .clipShape(Capsule())

                    Text("LGBT+")
                        .font(.caption)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .background(Color.gray.opacity(0.15))
                        .clipShape(Capsule())

                    Text("Gender Neutral Bathrooms")
                        .font(.caption)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .background(Color.gray.opacity(0.15))
                        .clipShape(Capsule())
                }
            }
            .padding()
        }
        .navigationTitle("Event Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}

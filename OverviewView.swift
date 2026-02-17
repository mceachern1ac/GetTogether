//
//  OverviewView.swift
//  TamailaPersonal
//
//  Created by Tamaila Jackson on 11/18/25.
//

import SwiftUI

struct OverviewView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {

                // Title
                Text("Rewards")
                    .font(.title2.weight(.semibold))
                    .foregroundColor(.iconBlack)

                // Top stats row (points + events)
                HStack(spacing: 12) {
                    StatCard(
                        title: "Points",
                        value: "1,250",
                        subtitle: "Lifetime points"
                    )

                    StatCard(
                        title: "Events",
                        value: "8",
                        subtitle: "Attended this month"
                    )
                }

                // Streak card
                VStack(alignment: .leading, spacing: 12) {
                    Text("Event Streak")
                        .font(.headline)
                        .foregroundColor(.iconBlack)

                    Text("You've attended 3 community events in a row. Keep going to earn bonuses!")
                        .font(.subheadline)
                        .foregroundColor(.iconBlack)

                    // streak progress bar
                    ZStack(alignment: .leading) {
                        Capsule()
                            .fill(Color.appBackground.opacity(0.4))
                            .frame(height: 8)

                        Capsule()
                            .fill(Color.appPurple)
                            .frame(width: 140, height: 8) // fake progress
                    }
                }
                .cardStyle()

                // Badges earned section
                VStack(alignment: .leading, spacing: 12) {
                    Text("Badges Earned")
                        .font(.headline)
                        .foregroundColor(.appTextPrimary)

                    HStack(spacing: 10) {
                        BadgePill(text: "First Event")
                        BadgePill(text: "Tech Meetup")
                        BadgePill(text: "Community Helper")
                    }
                }
                .cardStyle()

                // Next reward
                VStack(alignment: .leading, spacing: 12) {
                    Text("Next Reward")
                        .font(.headline)
                        .foregroundColor(.iconBlack)

                    Text("Attend 2 more events to unlock your next milestone reward.")
                        .font(.subheadline)
                        .foregroundColor(.iconBlack)

                    Button {
                        // Add navigation later
                    } label: {
                        Text("Open Reward Center")
                            .font(.subheadline.weight(.semibold))
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 12)
                            .background(Color.appPurple)
                            .foregroundColor(.white)
                            .cornerRadius(12)
                    }
                }
                .cardStyle()

                Spacer(minLength: 40)
            }
            .padding(.horizontal)
            .padding(.top, 16)
        }
        .background(Color.appBackground.ignoresSafeArea())
    }
}

//
// MARK: - COMPONENTS
//

// Stat card (Points, Events)
struct StatCard: View {
    let title: String
    let value: String
    let subtitle: String

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title.uppercased())
                .font(.caption)
                .foregroundColor(.secondary) // adaptive, always readable

            Text(value)
                .font(.title3.weight(.bold))
                .foregroundColor(.appTextPrimary)

            Text(subtitle)
                .font(.caption)
                .foregroundColor(.secondary) // adaptive, always readable
        }
        .cardStyle()
        .frame(maxWidth: .infinity)
    }
}

// Badge pill view (contrast-safe)
struct BadgePill: View {
    let text: String

    var body: some View {
        Text(text)
            .font(.caption)
            .foregroundColor(.appTextPrimary)
            .padding(.horizontal, 12)
            .padding(.vertical, 6)
            .background(
                Capsule()
                    .fill(Color(.systemGray6))
            )
    }
}

//
// MARK: - CARD STYLE MODIFIER
//

extension View {
    func cardStyle() -> some View {
        self
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .fill(Color.white)
            )
            .shadow(color: .black.opacity(0.05), radius: 8, x: 0, y: 4)
    }
}

#Preview {
    OverviewView()
        .environmentObject(SavedEventsStore())
}

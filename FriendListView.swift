//
//  Friendlist.swift
//  TamailaPersonal
//
//  Created by Tamaila Jackson on 11/13/25.
//
import SwiftUI

struct FriendListView: View {
    let friends: [Friend] = [
        Friend(name: "Jayla Brown",    username: "@jayla"),
        Friend(name: "Marcus Green",   username: "@marc"),
        Friend(name: "Meloni Brown",   username: "@melb"),
        Friend(name: "Destiny Gardener", username: "@destiny01")
    ]

    var body: some View {
        ScrollView {
            VStack(spacing: 12) {
                ForEach(friends) { friend in
                    HStack(spacing: 12) {
                        Image("GenericAvatar1")
                            .resizable()
                            .scaledToFill()
                            .frame(width: 44, height: 44)
                            .clipShape(Circle())
                            .overlay(
                                Circle()
                                    .stroke(Color.appPurple.opacity(0.4), lineWidth: 2)
                            )

                        VStack(alignment: .leading, spacing: 4) {
                            // Name and username on the same line
                            HStack(spacing: 6) {
                                Text(friend.name)
                                    .font(.headline)
                                    .foregroundColor(.appTextPrimary)

                                Text(friend.username)
                                    .font(.subheadline)
                                    .foregroundColor(.secondary) // adaptive and readable
                            }

                            // Optional: keep a secondary line for future info
                            // Text("Mutuals: 5")
                            //     .font(.caption)
                            //     .foregroundColor(.appTextSecondary)
                        }

                        Spacer()

                        Image(systemName: "chevron.right")
                            .font(.subheadline)
                            .foregroundColor(.appTextSecondary.opacity(0.6))
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 10)
                    .background(
                        RoundedRectangle(cornerRadius: 18, style: .continuous)
                            .fill(Color.white)
                            .shadow(color: .black.opacity(0.05),
                                    radius: 6, x: 0, y: 3)
                    )
                    .padding(.horizontal, 16)
                }
            }
            .padding(.vertical, 8)
        }
        .background(Color.appBackground.ignoresSafeArea())
    }
}

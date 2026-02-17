//
//  YourAppNameApp.swift
//  TamailaPersonal
//
//  Created by Tamaila Jackson on 11/18/25.
//
// ProfileView.swift
import SwiftUI

struct ProfileView: View {

    // Which section of the profile is selected
    enum ProfileSection: Int {
        case overview = 0
        case moodboard = 1
        case friends   = 2
    }

    @State private var selectedTab: ProfileSection = .overview

    var body: some View {
        VStack(spacing: 0) {

            // Header at the top
            ProfileHeaderView()

            // Tabs under the header
            Picker("Section", selection: $selectedTab) {
                Text("Overview").tag(ProfileSection.overview)
                Text("Mood Board").tag(ProfileSection.moodboard)
                Text("Friends").tag(ProfileSection.friends)
            }
            .pickerStyle(.segmented)
            .padding(.horizontal)
            .padding(.top, 10)

            // Main content for each tab
            Group {
                switch selectedTab {
                case .overview:
                    OverviewView()          // rewards / stats / badges go here
                case .moodboard:
                    MoodBoardView()        // make sure you have this view defined
                case .friends:
                    FriendListView()      // NOTE: matches `struct FriendListView`
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .background(Color.appBackground.ignoresSafeArea())
        .navigationTitle("Profile")
        .navigationBarTitleDisplayMode(.inline)
    }
}

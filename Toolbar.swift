import SwiftUI

struct BottomToolbar: View {
    @Binding var selectedView: ContentView.ViewType
    @EnvironmentObject var savedEventsStore: SavedEventsStore

    var body: some View {
        // No NavigationStack here; it should inherit the one from ContentView
        HStack {
            Spacer()
            Button(action: {
                // Switch to feed view
                selectedView = .feed
            }) {
                Image(systemName: "house")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 32, height: 32)
                    .foregroundColor(.offWhite)
            }
            Spacer()
            NavigationLink(destination: SearchView()) {
                Image(systemName: "magnifyingglass")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 32, height: 32)
                    .foregroundColor(.offWhite)
            }
            Spacer()
            NavigationLink(destination: AddEventView()) {
                Image(systemName: "plus.square")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 32, height: 32)
                    .foregroundColor(.offWhite)
            }
            Spacer()
            NavigationLink(destination: GridView().environmentObject(savedEventsStore)) {
                Image(systemName: "square.grid.2x2")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 32, height: 32)
                    .foregroundColor(.offWhite)
            }
            Spacer()
            NavigationLink(destination: ProfileView()) {
                ZStack {
                    Circle()
                        .fill(Color.deepPurple)
                        .frame(width: 48, height: 48)
                    Image(systemName: "person.crop.circle")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 32, height: 32)
                        .foregroundColor(.offWhite)
                }
            }
            Spacer()
        }
        .padding(.vertical, 8)
        .background(Color.lavendar)
    }
}

// Placeholder destination views
struct AddView: View { var body: some View { Text("Add") } }

// Note: There is also a GridView.swift in the project that defines a real GridView.
// This placeholder is not needed if that file is included in the target.
// If both exist, you may get a duplicate symbol/type error. Remove this placeholder if so.
// Keeping only the real GridView from GridView.swift is recommended.

// Remove this placeholder if you use the real GridView in GridView.swift
// struct GridView: View { var body: some View { Text("Grid") } }

// struct ProfileView: View { var body: some View { Text("Profile") } }

struct SearchView: View {
    @State private var searchText = ""
    let allEvents: [Event] = sampleEvents

    var filteredEvents: [Event] {
        if searchText.isEmpty {
            return allEvents
        } else {
            return allEvents.filter { event in
                event.title.localizedCaseInsensitiveContains(searchText) ||
                event.location.localizedCaseInsensitiveContains(searchText)
            }
        }
    }

    var body: some View {
        VStack {
            TextField("Search events...", text: $searchText)
                .padding(12)
                .background(Color(.systemGray6))
                .cornerRadius(10)
                .padding(.horizontal)
                .padding(.top)

            List(filteredEvents) { event in
                VStack(alignment: .leading) {
                    Text(event.title).font(.headline)
                    Text(event.location).font(.subheadline).foregroundColor(.gray)
                    Text("\(Int(event.distance)) miles away").font(.caption)
                }
                .padding(.vertical, 4)
            }
            .listStyle(.plain)
        }
        .navigationTitle("Search")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack { // Preview needs a NavigationStack for NavigationLink
        VStack {
            Spacer()
            BottomToolbar(selectedView: .constant(.feed))
                .environmentObject(SavedEventsStore())
        }
    }
}

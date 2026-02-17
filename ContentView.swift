import SwiftUI
struct ContentView: View {
    enum ViewType: String, CaseIterable, Identifiable {
        case feed = "Feed"
        case calendar = "Calendar"
        var id: String { self.rawValue }
    }
    @StateObject var savedEventsStore = SavedEventsStore()
    @State private var selectedView: ViewType = .feed

    var body: some View {
        NavigationStack {
            ZStack {
                Image(.backgroundimage)
                    .resizable()
                    .ignoresSafeArea()

                VStack {
                    // Segmented Picker
                    Picker("Select View", selection: $selectedView) {
                        ForEach(ViewType.allCases) { viewType in
                            Text(viewType.rawValue).tag(viewType)
                        }
                    }
                    .pickerStyle(.segmented)
                    .padding(.horizontal)
                    .padding(.bottom, 90)

                    if selectedView == .feed {
                        FeedView()
                            .environmentObject(savedEventsStore)
                    } else {
                        CalendarFeedView()
                    }

                    Spacer(minLength: 0)
                    BottomToolbar(selectedView: $selectedView)
                        .environmentObject(savedEventsStore)
                }
            }
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Image("logo") // replace with your asset name
                        .resizable()
                        .scaledToFit()
                        .frame(height: 40) // adjust as needed
                }
            }
            .navigationTitle("") // keep the title area clean
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(SavedEventsStore())
}

import SwiftUI

struct FeedView: View {
    var events: [Event] = sampleEvents // Use your real dummy events

    var body: some View {
        VStack(spacing: 0) {
            FeedListView(events: events)
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        }
        .padding(.horizontal)
    }
}

struct FeedListView: View {
    var events: [Event]

    var body: some View {
        ScrollView {
            VStack(spacing: 12) {
                ForEach(events) { event in
                    NavigationLink(destination: EventDetailPage(event: event)) {
                        FeedItemView(event: event)
                            .contentShape(Rectangle()) // ensure full row is tappable
                    }
                    .buttonStyle(.plain) // keep the cell look (no link styling)
                }
            }
            .padding(.vertical)
        }
        .cornerRadius(16)
        .shadow(radius: 8)
    }
}

struct FeedItemView: View {
    let event: Event
    @EnvironmentObject var savedEventsStore: SavedEventsStore
    @State private var likes = Int.random(in: 50...200)
    @State private var comments = Int.random(in: 0...20)
    @State private var saves = Int.random(in: 10...40)
    @State private var shares = Int.random(in: 20...100)

    var body: some View {
        HStack(alignment: .center, spacing: 16) {
            Circle()
                .fill(Color.purple.opacity(0.2))
                .frame(width: 30, height: 30)
                .overlay(Text(String(event.title.prefix(1))).foregroundColor(.black))
            VStack(alignment: .leading, spacing: 4) {
                Text(event.handle ?? event.businessName ?? "@" + event.title.replacingOccurrences(of: " ", with: "").lowercased()).bold()
                Text(event.location).font(.subheadline).foregroundColor(.gray)
                Text(event.title).font(.headline)
                Text("\(Int(event.distance)) miles away! Event in \(timeUntil(event.date))")
                    .font(.caption)
                HStack {
                    Button(action: { likes += 1 }) {
                        Label("\(likes)", systemImage: "heart")
                    }
                    Button(action: { comments += 1 }) {
                        Label("\(comments)", systemImage: "text.bubble")
                    }
                    Button(action: { savedEventsStore.toggleSave(event: event)}) {
                        Label(
                            savedEventsStore.isSaved(event: event) ? "Saved" : "Save",
                            systemImage: savedEventsStore.isSaved(event: event) ? "bookmark.fill" : "bookmark"
                        )
                    }
                    Button(action: { shares += 1 }) {
                        Label("\(shares)", systemImage: "square.and.arrow.up")
                    }
                }
                .font(.caption)
                .foregroundColor(Color.deepPurple)
            }
            // Show event image if available, else placeholder
            if let name = event.imageName, !name.isEmpty {
                Image(name)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 80, height: 80)
                    .clipped()
                    .cornerRadius(12)
            } else {
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color.iconBlack, lineWidth: 2)
                    .frame(width: 80, height: 80)
                    .overlay(
                        Image(systemName: "photo")
                            .resizable()
                            .scaledToFit()
                            .padding(16)
                            .foregroundColor(Color.myDarkGray)
                    )
            }
        }
        .padding()
        .background(Color.offWhite)
        .cornerRadius(12)
        .shadow(radius: 2)
    }

    func timeUntil(_ date: Date) -> String {
        let interval = Int(date.timeIntervalSinceNow)
        let hours = max(0, interval) / 3600
        let minutes = (max(0, interval) % 3600) / 60
        return "\(hours)hrs\(minutes)min"
    }
}

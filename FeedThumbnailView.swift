import SwiftUI

struct FeedThumbnailView: View {
    let events: [Event]
    let selectedDate: Date

    var body: some View {
        let dayEvents = events.filter { Calendar.current.isDate($0.date, inSameDayAs: selectedDate) }

        VStack(alignment: .center, spacing: 8) {
            Text("\(dayEvents.count) Events going on near you!")
                .font(.body)
                .multilineTextAlignment(.center)

            Button(action: {
                // TODO: Wire navigation or callback here when you have a router or parent-driven action.
                // Example in the future:
                // onViewFeeds?(selectedLocation, radius, selectedDate)
            }) {
                Text("View Event Feeds")
                    .foregroundColor(Color.deepPurple)
                    .fontWeight(.bold)
            }
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .center)
        .background(Color.lavendar.opacity(0.2))
        .cornerRadius(16)
        .shadow(radius: 4)
    }
}

#Preview {
    //FeedThumbnailView(date: <#Date#>)
}

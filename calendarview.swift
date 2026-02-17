import SwiftUI
import Foundation

struct CalendarFeedView: View {
    @State private var searchText: String = ""
    @State private var locationSearchText: String = ""
    @State private var selectedLocation: String = ""
    @State private var radius: Double = 10
    @State private var selectedDate = Date()

    var body: some View {
        // Content only; no NavigationStack, no background here
        ScrollView {
            VStack(alignment: .leading, spacing: 12) {
                TextField("Search keywords...", text: $searchText)
                    .padding(12)
                    .background(Color(.systemGray6))
                    .cornerRadius(20)

                VStack(alignment: .leading, spacing: 8) {
                    TextField("Enter a city or address...", text: $locationSearchText)
                        .padding(12)
                        .background(Color(.systemGray6))
                        .cornerRadius(10)
                    if !selectedLocation.isEmpty {
                        Text("Selected: \(selectedLocation)")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    }
                }

                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Text("Radius:")
                            .fontWeight(.semibold)
                        Spacer()
                        Text("\(Int(radius)) miles")
                            .foregroundColor(.deepPurple)
                    }
                    Slider(value: $radius, in: 1...100, step: 1)
                        .tint(.lavendar)
                }

                DatePicker(
                    "",
                    selection: $selectedDate,
                    displayedComponents: [.date]
                )
                .datePickerStyle(.graphical)
                .tint(.deepPurple)

                FeedThumbnailView(events: sampleEvents, selectedDate: selectedDate)
            }
            .padding(.horizontal)
            .padding(.vertical, 8)
        }
        .frame(maxWidth: .infinity, alignment: .top)
    }
}

#Preview {
    CalendarFeedView()
}


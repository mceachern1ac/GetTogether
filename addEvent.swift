//
//  addEvent.swift
//  maraApp
//
//  Created by Amara Williams on 10/30/25.
//

import SwiftUI
import EventKit
import MapKit
import CoreLocation
import PhotosUI

struct AddEventView: View {
    // MARK: - State
    @State private var eventTitle: String = ""
    @State private var eventLocation: String = ""
    @State private var startDate: Date = Date()
    @State private var endDate: Date = Date()
    @State private var eventStore: EKEventStore = EKEventStore()
    @State private var selectedItems: [PhotosPickerItem] = []
    @State private var selectedImages: [UIImage] = []
    @State private var showImageAlert: Bool = false
    
    @State private var tags: [String] = []
    @State private var tagInput: String = ""
    
    private let maxTagLength = 25
    private let maxTags = 3
    
    // MARK: - Body
    var body: some View {
        Form {
            // MARK: Event Details
            Section(header: Text("Event Details").textCase(nil)) {
                TextField("Title", text: $eventTitle)
                TextField("Location", text: $eventLocation)
                DatePicker("Starts", selection: $startDate, displayedComponents: [.date, .hourAndMinute])
                DatePicker("Ends", selection: $endDate, displayedComponents: [.date, .hourAndMinute])
            }
            
            // MARK: Tags
            Section(
                header: Text("Tags").textCase(nil),
                footer: Text("Max \(maxTags) tags • \(maxTagLength) chars each")
            ) {
                // Show existing tags
                if !tags.isEmpty {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack {
                            ForEach(Array(tags.enumerated()), id: \.offset) { index, tag in
                                HStack(spacing: 6) {
                                    Text(tag)
                                        .font(.caption)
                                    Button(role: .destructive) {
                                        tags.remove(at: index)
                                    } label: {
                                        Image(systemName: "xmark.circle.fill")
                                    }
                                }
                                .padding(.horizontal, 10)
                                .padding(.vertical, 6)
                                .background(Color.gray.opacity(0.15))
                                .clipShape(Capsule())
                            }
                        }
                    }
                }

                // Add new tag input field + button
                HStack {
                    TextField("Add a tag", text: $tagInput)
                        .onChange(of: tagInput) { _, newValue in
                            if newValue.count > maxTagLength {
                                tagInput = String(newValue.prefix(maxTagLength))
                            }
                        }

                    Button("Add") {
                        let trimmed = tagInput.trimmingCharacters(in: .whitespacesAndNewlines)
                        guard !trimmed.isEmpty, trimmed.count <= maxTagLength, tags.count < maxTags else { return }

                        // Prevent duplicates (case-insensitive)
                        if !tags.contains(where: { $0.caseInsensitiveCompare(trimmed) == .orderedSame }) {
                            tags.append(trimmed)
                        }
                        tagInput = ""
                    }
                    .disabled(tagInput.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty || tags.count >= maxTags)
                }
            }

            
            // MARK: Images
            Section(header: Text("Images (1–10)").textCase(nil)) {
                PhotosPicker(selection: $selectedItems, maxSelectionCount: 10, matching: .images) {
                    Label("Upload Images", systemImage: "photo.on.rectangle.angled")
                }
                .onChange(of: selectedItems) { oldValue, newValue in
                    if newValue.count > 10 {
                        selectedItems = Array(newValue.prefix(10))
                    }
                    loadSelectedImages(from: selectedItems)
                }
                
                if !selectedImages.isEmpty {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 8) {
                            ForEach(Array(selectedImages.enumerated()), id: \.offset) { _, img in
                                Image(uiImage: img)
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 64, height: 64)
                                    .clipped()
                                    .cornerRadius(8)
                            }
                        }
                        .padding(.vertical, 4)
                    }
                } else {
                    Text("Please upload at least one image.")
                        .foregroundStyle(.secondary)
                        .font(.footnote)
                }
            }
            
            // MARK: Save Button
            Section {
                Button("Save Event") {
                    saveEvent()
                }
                .buttonStyle(.borderedProminent)
            }
        }
        .scrollContentBackground(.hidden)
        .listStyle(.plain)
        .background {
            GeometryReader { proxy in
                Image("Backgroundimage")
                    .resizable()
                    .scaledToFill()
                    .frame(width: proxy.size.width, height: proxy.size.height)
                    .clipped()
            }
        }
        .onAppear {
            requestCalendarAccess()
        }
        .navigationTitle("New Event")
        .alert("Image Required", isPresented: $showImageAlert) {
            Button("OK", role: .cancel) {}
        } message: {
            Text("You must upload at least one image before saving the event.")
        }
    } // ✅ ← CLOSES BODY HERE
    
    
    // MARK: - Calendar Access
    private func requestCalendarAccess() {
        if #available(iOS 17.0, *) {
            eventStore.requestFullAccessToEvents { granted, error in
                if let error = error {
                    print("Calendar access error: \(error.localizedDescription)")
                } else if !granted {
                    print("Calendar access not granted")
                }
            }
        } else {
            eventStore.requestAccess(to: .event) { granted, error in
                if let error = error {
                    print("Calendar access error: \(error.localizedDescription)")
                } else if !granted {
                    print("Calendar access not granted")
                }
            }
        }
    }
    
    // MARK: - Save Event
    private func saveEvent() {
        guard !selectedImages.isEmpty else {
            showImageAlert = true
            return
        }
        
        let event = EKEvent(eventStore: eventStore)
        event.title = eventTitle
        event.location = eventLocation
        event.startDate = startDate
        event.endDate = endDate
        event.calendar = eventStore.defaultCalendarForNewEvents
        
        do {
            try eventStore.save(event, span: .thisEvent, commit: true)
            print("✅ Event saved")
        } catch {
            print("❌ Failed to save event: \(error.localizedDescription)")
        }
    }
    
    // MARK: - Load Images
    @MainActor
    private func loadSelectedImages(from items: [PhotosPickerItem]) {
        selectedImages.removeAll()
        Task {
            var images: [UIImage] = []
            for item in items.prefix(10) {
                if let data = try? await item.loadTransferable(type: Data.self),
                   let image = UIImage(data: data) {
                    images.append(image)
                }
            }
            selectedImages = images
        }
    }
}

#Preview {
    NavigationStack {
        AddEventView()
    }
}

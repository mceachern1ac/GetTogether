//
//  DummyEvents.swift
//  AubriPersonalCopy
//
//  Created by Aubri McEachern on 11/13/25.
//

import Foundation

let sampleEvents: [Event] = [
    Event(
        title: "Detroit Music Fest",
        date: Calendar.current.date(byAdding: .hour, value: 36, to: Date())!,
        location: "Detroit, MI",
        distance: 12,
        handle: "@detroitbeats",
        businessName: "Detroit Beats LLC",
        likes: 150,
        comments: 10,
        interested: 26,
        shares: 80,
        imageName: "img1"
    ),
    Event(
        title: "Grand Rapids Art Walk",
        date: Calendar.current.date(byAdding: .day, value: 2, to: Date())!,
        location: "Grand Rapids, MI",
        distance: 48,
        handle: "@grartwalk",
        businessName: "GR Art Collective",
        likes: 230,
        comments: 14,
        interested: 40,
        shares: 67,
        imageName: "img2"
    ),
    Event(
        title: "Thanksgiving Charity Run",
        date: Calendar.current.date(byAdding: .day, value: 3, to: Date())!,
        location: "Ann Arbor, MI",
        distance: 35,
        handle: "@run4good",
        businessName: "Charity Sports Org",
        likes: 94,
        comments: 3,
        interested: 12,
        shares: 22,
        imageName: "img3"
    ),
    Event(
        title: "Small Biz Saturday",
        date: Calendar.current.date(byAdding: .day, value: 5, to: Date())!,
        location: "Detroit, MI",
        distance: 16,
        handle: "@shopsmall",
        businessName: "Downtown Assoc.",
        likes: 68,
        comments: 8,
        interested: 23,
        shares: 40,
        imageName: "img4"
    ),
    Event(
        title: "Holiday Craft Market",
        date: Calendar.current.date(byAdding: .day, value: 6, to: Date())!,
        location: "Lansing, MI",
        distance: 62,
        handle: "@crafts4u",
        businessName: "MI Makers",
        likes: 192,
        comments: 12,
        interested: 38,
        shares: 90,
        imageName: "img5"
    ),
    Event(
        title: "Winter Lights Parade",
        date: Calendar.current.date(byAdding: .day, value: 7, to: Date())!,
        location: "Detroit, MI",
        distance: 10,
        handle: "@citylightparade",
        businessName: "City Council",
        likes: 310,
        comments: 27,
        interested: 54,
        shares: 150,
        imageName: "img6"
    ),
    Event(
        title: "Tech Networking Night",
        date: Calendar.current.date(byAdding: .day, value: 8, to: Date())!,
        location: "Troy, MI",
        distance: 23,
        handle: "@mitnetworkers",
        businessName: "MIT Networking",
        likes: 85,
        comments: 5,
        interested: 19,
        shares: 34,
        imageName: "img7"
    ),
    Event(
        title: "Jazz & Java",
        date: Calendar.current.date(byAdding: .day, value: 9, to: Date())!,
        location: "Dearborn, MI",
        distance: 7,
        handle: "@jazzjava",
        businessName: "Bean Scene Cafe",
        likes: 127,
        comments: 9,
        interested: 24,
        shares: 46,
        imageName: "img8"
    ),
    Event(
        title: "Winter Wonderland Ball",
        date: Calendar.current.date(byAdding: .day, value: 10, to: Date())!,
        location: "Detroit, MI",
        distance: 13,
        handle: "@wonderball",
        businessName: "City Events",
        likes: 212,
        comments: 22,
        interested: 33,
        shares: 76,
        imageName: "img9"
    ),
    Event(
        title: "Holiday Movie Night",
        date: Calendar.current.date(byAdding: .day, value: 11, to: Date())!,
        location: "Livonia, MI",
        distance: 21,
        handle: "@movienightmi",
        businessName: "Outdoor Films MI",
        likes: 178,
        comments: 13,
        interested: 29,
        shares: 59,
        imageName: "img10"
    )
]

//
//  EventView.swift
//  AubriPersonalCopy
//
//  Created by Aubri McEachern on 11/11/25.
//

import SwiftUI

struct EventView: View {
    @State var description: String
    @State var date: Date
    @State var title: String
    @State var address: String
    var body: some View {
        Text("\(description)")
            .font(.largeTitle)
        
        Text("Date: \(date)")
    }
}

#Preview {
    EventView(description: "", date: Date.now, title: "", address: "")
}




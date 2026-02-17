//
//  Inputview.swift
//  AubriPersonalCopy
//
//  Created by Aubri McEachern on 11/11/25.
//

import SwiftUI

struct Inputview: View {
    @State var description: String = ""
    @State var title: String = ""
    @State var address: String = ""
    @Binding var myEvents: [AppEvent]
    var body: some View {
        ZStack {
            
            VStack {
                TextField("Enter information on description", text: $description)
                    .padding()
                
                TextField("Enter information on title", text: $title)
                    .padding()
                
                TextField("Enter information on address", text: $address)
                    .padding()
                
                Button {
                    
                } label: {
                    
                }

                
            }
            .padding()
        }
        
    }
}

#Preview {
    Inputview(myEvents: .constant([]))
}

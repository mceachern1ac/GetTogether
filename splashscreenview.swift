//
//  splashscreenview.swift
//  AubriPersonalCopy
//
//  Created by Aubri McEachern on 11/20/25.
//

import Foundation
import SwiftUI

struct SplashScreenView: View {
    @State private var animate = false
    @State private var showMainContent = false

    var body: some View {
        if showMainContent {
            ContentView() // Your main app view
        } else {
            ZStack {
                ShimmerBackground()
                VStack(spacing: 24) {
                    Image("logo")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 120, height: 120)
                        .scaleEffect(animate ? 1.1 : 0.9)
                        .opacity(animate ? 1 : 0.7)
                        .animation(.easeInOut(duration: 1).repeatForever(autoreverses: true), value: animate)

                    Text("Let's GetTogether!")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.offWhite)
                        .opacity(animate ? 1 : 0.5)
                        .offset(y: animate ? 0 : 20)
                        .animation(.easeInOut(duration: 1).repeatForever(autoreverses: true), value: animate)
                }
            }
            .onAppear {
                animate = true
                // Show splash for 2 seconds, then show main content
                DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                    withAnimation {
                        showMainContent = true
                    }
                }
            }
        }
    }
}

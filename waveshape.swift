//
//  waveshape.swift
//  AubriPersonalCopy
//
//  Created by Aubri McEachern on 11/20/25.
//

import Foundation
import SwiftUI

struct WaveShape: Shape {
    func path(in rect: CGRect) -> Path {
            var path = Path()
            // Start at top left
            path.move(to: CGPoint(x: 0, y: rect.height * 0.35))
            // Draw a wave across the top
            path.addCurve(
                to: CGPoint(x: rect.width, y: rect.height * 0.25),
                control1: CGPoint(x: rect.width * 0.3, y: rect.height * 0.10),
                control2: CGPoint(x: rect.width * 0.7, y: rect.height * 0.50)
            )
            // Down right
            path.addLine(to: CGPoint(x: rect.width, y: rect.height))
            // Down left
            path.addLine(to: CGPoint(x: 0, y: rect.height))
            // Close
            path.closeSubpath()
            return path
        }
    }

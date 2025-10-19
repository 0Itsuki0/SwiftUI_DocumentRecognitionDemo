//
//  BoundingRegion.swift
//  DocumentRecognitionDemo
//
//  Created by Itsuki on 2025/10/18.
//

import SwiftUI
import Vision

struct BoundingRegion: Shape {
    let region: NormalizedRegion
    
    func path(in rect: CGRect) -> Path {
        let scale = CGSize(width: rect.width, height: rect.height)
        let points = region.points.map { $0.toImageCoordinates(scale, origin: .upperLeft) }
        return Path { path in
            path.move(to: points[0])
            for point in points.dropFirst() {
                path.addLine(to: point)
            }
            path.closeSubpath()
        }
    }
}

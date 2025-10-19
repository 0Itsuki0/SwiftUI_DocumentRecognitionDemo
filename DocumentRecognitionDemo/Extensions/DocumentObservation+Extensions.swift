//
//  DocumentObservation+Extensions.swift
//  DocumentRecognitionDemo
//
//  Created by Itsuki on 2025/10/19.
//

import SwiftUI
import Vision

extension DocumentObservation.Container.Table {
    var detectedData: [DocumentObservation.Container.DataDetectorMatch] {
        return rows.flatMap({ cells in
            return cells.flatMap(\.detectedData)
        })
    }
}


extension DocumentObservation.Container.Table.Cell {
    var detectedData: [DocumentObservation.Container.DataDetectorMatch] {
        return self.content.text.detectedData
    }
}

extension DocumentObservation.Container.List {
    var detectedData: [DocumentObservation.Container.DataDetectorMatch] {
        return items.flatMap(\.detectedData)
    }
}

extension DocumentObservation.Container.List.Item {
    var detectedData: [DocumentObservation.Container.DataDetectorMatch] {
        return self.content.text.detectedData
    }
}

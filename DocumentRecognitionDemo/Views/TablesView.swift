//
//  TablesView.swift
//  DocumentRecognitionDemo
//
//  Created by Itsuki on 2025/10/19.
//


import SwiftUI
import Vision

struct TablesView: View {
    var tables: [DocumentObservation.Container.Table]
    var body: some View {
        ScrollView {
            let allDetectedData = tables.flatMap(\.detectedData)
            LazyVStack( alignment: .leading, spacing: 36,) {
                if tables.isEmpty {
                    NoDetectionResultView(title: "No Tables Detected!")
                }
                ForEach(tables, id: \.self) { t in
                    table(t)
                }
                NavigationLink(destination: {
                    DetectedDataView(detectedData: allDetectedData)
                }, label: {
                    Text("Detected Data")
                })
            }
            .padding()
            .scrollTargetLayout()
        }
        .navigationTitle("Tables Extracted")
        .navigationBarTitleDisplayMode(.large)
        .background(.yellow.opacity(0.1))
    }
    
    @ViewBuilder
    private func table(_ table: DocumentObservation.Container.Table) -> some View {
        let rows = table.rows
        Section {
            VStack {
                ForEach(rows, id: \.self) { r in
                    VStack(spacing: 0) {
                        row(r)
                        Divider()
                    }
                }
            }
        }

    }
    
    @ViewBuilder
    private func row(_ cells: [DocumentObservation.Container.Table.Cell]) -> some View {
        let count = cells.count
        HStack {
            ForEach(cells, id: \.self) { c in
                Text(c.content.text.transcript)
                    .lineLimit(1)
                    .containerRelativeFrame(.horizontal, count: count, spacing: 8, alignment: .leading)
            }

        }
    }
    
}

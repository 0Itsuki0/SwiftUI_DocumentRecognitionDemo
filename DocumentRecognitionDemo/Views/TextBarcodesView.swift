//
//  TextBarcodesView.swift
//  DocumentRecognitionDemo
//
//  Created by Itsuki on 2025/10/19.
//

import SwiftUI
import Vision

struct TextBarcodesView: View {
    var barcodes: [BarcodeObservation]
    var text: DocumentObservation.Container.Text
    var paragraphs: [DocumentObservation.Container.Text]
    var title: DocumentObservation.Container.Text?
    
    var body: some View {
        let allDetectedData: [DocumentObservation.Container.DataDetectorMatch] = ([text] + paragraphs + (title == nil ? [] : [title!]) ).flatMap(\.detectedData)

        ScrollView {
            LazyVStack(alignment: .leading, spacing: 36) {
                Section {
                    VStack(alignment: .leading) {
                        titleText("Title")
                        if let title {
                            Text(title.transcript)
                                .font(.subheadline)
                                .foregroundStyle(.secondary)

                        } else {
                            NoDetectionResultView(title: "No Title Detected!")
                        }
                    }
                }
                
                Section {
                    VStack(alignment: .leading) {
                        titleText("Text")
                        Text(text.transcript)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)

                    }
                }
                
                Section {
                    VStack(alignment: .leading) {
                        titleText("Barcodes")
                        
                        if barcodes.isEmpty {
                            NoDetectionResultView(title: "No Barcode Detected!")
                        }
                        
                        ForEach(barcodes, id: \.self) { barcode in
                            Text(barcode.payloadString ?? "No String Payload available")
                        }
                        .font(.subheadline)
                        .foregroundStyle(.secondary)

                    }
                }

                
                Section {
                    VStack(alignment: .leading) {
                        titleText("Paragraphs")
                        
                        if paragraphs.isEmpty {
                            NoDetectionResultView(title: "No Paragraphs Detected!")
                        }
                        
                        ForEach(paragraphs, id: \.self) { paragraph in
                            Text(paragraph.transcript)
                        }
                        .font(.subheadline)
                        .foregroundStyle(.secondary)

                    }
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
        .navigationTitle("Texts & Barcodes")
        .navigationBarTitleDisplayMode(.large)
        .background(.yellow.opacity(0.1))

    }

    private func titleText(_ text: any StringProtocol) -> some View {
        Text(text)
            .fontWeight(.semibold)
            .foregroundStyle(.primary)
    }
}

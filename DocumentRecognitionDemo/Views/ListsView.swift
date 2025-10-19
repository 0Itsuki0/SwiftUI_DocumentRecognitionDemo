//
//  ListsView.swift
//  DocumentRecognitionDemo
//
//  Created by Itsuki on 2025/10/19.
//

import SwiftUI
import Vision

struct ListsView: View {
    var lists: [DocumentObservation.Container.List]
    var body: some View {
        let allDetectedData = lists.flatMap(\.detectedData)

        ScrollView {
            LazyVStack( alignment: .leading, spacing: 36,) {
                if lists.isEmpty {
                    NoDetectionResultView(title: "No Lists Detected!")
                }

                ForEach(lists, id: \.self) { list in
                    Section {
                        VStack {
                            ForEach(list.items, id: \.self) { item in
                                Text(item.content.text.transcript)
                                    .lineLimit(1)
                            }
                        }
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
        .navigationTitle("Lists Extracted")
        .navigationBarTitleDisplayMode(.large)
        .background(.yellow.opacity(0.1))

    }

}

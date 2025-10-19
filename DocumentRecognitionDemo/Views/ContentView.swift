//
//  ContentView.swift
//  DocumentRecognitionDemo
//
//  Created by Itsuki on 2025/10/19.
//

import SwiftUI
import Vision

struct ContentView: View {
    
    @State private var observations: [DocumentObservation] = []
    @State private var image: Image?
    @State private var imageData: Data?
    @State private var minimumTextHeightFraction: Float = 1/32
    @State private var error: String?
    
    private let visionService = VisionService()
    
    var body: some View {
        let allTables: [DocumentObservation.Container.Table] = observations.flatMap(\.document.tables)
        let allLists: [DocumentObservation.Container.List] = observations.flatMap(\.document.lists)

        NavigationStack {
            ScrollView {
                LazyVStack(alignment: .leading, spacing: 36) {
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Minimum Text Height Fraction")
                            .font(.headline)
                       
                        HStack(spacing: 16) {
                            Slider(value: $minimumTextHeightFraction, in: 0.0...1/30, step: 0.0001)
                            
                            Text(String(format: "%.5f", minimumTextHeightFraction))
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                            
                            Button(action: {
                                Task {
                                    await self.analyze()
                                }
                            }, label: {
                                Text("Analyze")
                            })
                        }

                    }
                    
                    if let error {
                        Text(error)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .font(.subheadline)
                            .foregroundStyle(.red)
                    }
                    
                    
                    image?
                        .resizable()
                        .scaledToFit()
                        .overlay(alignment: .topLeading, content: {
                            let tableBounds = allTables.compactMap(\.boundingRegion)
                            

                            
                            ForEach(tableBounds, id:\.self) { bounds in
                                BoundingRegion(region: bounds)
                                    .fill(.clear)
                                    .stroke(.red, style: .init(lineWidth: 2))
                            }
                            
                            let listBounds = allLists.compactMap(\.boundingRegion)
                            
                            ForEach(listBounds, id:\.self) { bounds in
                                BoundingRegion(region: bounds)
                                    .fill(.clear)
                                    .stroke(.blue, style: .init(lineWidth: 2))

                            }
                        })
                        .overlay(alignment: .topLeading, content: {
                            VStack(alignment: .leading, spacing: 0) {
                                if !allTables.isEmpty {
                                    HStack {
                                        Text("- Table: ")
                                            
                                        Rectangle()
                                            .fill(.red)
                                            .frame(width: 16, height: 4)
                                    }
                                }
                                if !allLists.isEmpty {
                                    HStack {
                                        Text("- List: ")
                                        Rectangle()
                                            .fill(.blue)
                                            .frame(width: 16, height: 4)
                                    }
                                }
                            }
                            .font(.caption)
                            .fontWeight(.semibold)
                            .padding(.all, 4)
                            .background(RoundedRectangle(cornerRadius: 4).fill(.white))
                        })
                                        
                    
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Detection Results")
                            .font(.headline)
                        
                        if observations.isEmpty {
                            NoDetectionResultView(title: "No results available!")
                        }
                        
                        
                        ForEach(observations, id: \.uuid) { observation in
                            let document = observation.document
                            
                                
                            HStack(alignment: .top, spacing: 24) {
                                Text("●")
                                
                                VStack(alignment: .leading) {
                                    HStack(spacing: 24) {
                                        NavigationLink(destination: {
                                            TablesView(tables: document.tables)
                                        }, label: {
                                            Text("Tables")
                                        })
                                        
                                        NavigationLink(destination: {
                                            ListsView(lists: document.lists)
                                        }, label: {
                                            Text("Lists")
                                        })
                                        
                                        NavigationLink(destination: {
                                            TextBarcodesView(barcodes: document.barcodes,
                                                text: document.text, paragraphs: document.paragraphs, title: document.title)
                                        }, label: {
                                            Text("Texts & Barcodes")
                                        })

                                    }

                                    
                                    Text("Confidence: \(String(format: "%.2f", observation.confidence))")
                                        .font(.subheadline)
                                        .foregroundStyle(.secondary)

                                }

                            }
                            
                        }
                    }
                    
                    
                }
                .scrollTargetLayout()
                .onAppear {
                    if self.image == nil {
                        guard let url = Bundle.main.url(forResource: "sampleDocument", withExtension: "png") else {
                            self.error = "URL not found"
                            return
                        }
                        guard let data = try? Data(contentsOf: url), let uiImage = UIImage(data: data) else {
                            self.error = "Failed to get image."
                            return
                        }
                        self.imageData = data
                        self.image = Image(uiImage: uiImage)
                    }
                }
            }
            .padding()
            .navigationTitle("Document Recognition")
            .navigationBarTitleDisplayMode(.large)
            .background(.yellow.opacity(0.1))
        }
    }
    
    
    private func analyze() async {
        self.error = nil
        self.observations = []
        do {
            guard let data = self.imageData else {
                self.error = "Failed to get image data."
                return
            }
            self.observations = try await visionService.analyzeDocument(data, minimumTextHeightFraction: self.minimumTextHeightFraction)
        } catch(let error) {
            print(error)
        }
    }
}

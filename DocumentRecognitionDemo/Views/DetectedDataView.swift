//
//  DetectedDataView.swift
//  DocumentRecognitionDemo
//
//  Created by Itsuki on 2025/10/19.
//


import SwiftUI
import Vision
import DataDetection

struct DetectedDataView: View {
    var detectedData: [DocumentObservation.Container.DataDetectorMatch]
    @Environment(\.openURL) private var openURL

    var body: some View {
        let extractedData: [DataDetector.Match] = detectedData.compactMap(\.match)
        ScrollView {
            LazyVStack(alignment: .leading, spacing: 8) {
                if extractedData.isEmpty {
                    NoDetectionResultView(title: "No Data Detected!")
                }
                ForEach(0..<extractedData.count, id: \.self) { index in
                    
                    let result: DataDetector.Match = extractedData[index]
                    switch result.details {
                    case .calendarEvent(let calendar):
                        titleText("Calendar Event")
                        Text(String("All day event: \(calendar.allDay)"))
                        HStack {
                            if let start = calendar.startDate {
                                Text(String("Start: \(start)"))
                            }
                            if let end = calendar.endDate {
                                Text(String("End: \(end)"))
                            }
                        }
                    case .link(let link):
                        titleText("URL")
                        let url = link.url
                        Button(action: {
                            openURL(url)
                        }, label: {
                            Text(url.lastPathComponent.isEmpty ? url.path(percentEncoded: false) : url.lastPathComponent)
                        })

                    case .emailAddress(let email):
                        titleText("Email")
                        Text(email.emailAddress)
                        
                    case .phoneNumber(let phone):
                        titleText("Phone Number")
                        Text(phone.phoneNumber)
                        
                    case .postalAddress(let postal):
                        titleText("Postal")
                        Text(postal.fullAddress)
                        
                    case .moneyAmount(let money):
                        titleText("Money")
                        Text(String("\(money.amount) (\(money.currency.identifier))"))
                        
                    case .flightNumber(let flight):
                        titleText("Flight Number")
                        Text("\(flight.airlineCode) \(flight.flightNumber)")
                        
                    case .shipmentTrackingNumber(let tracking):
                        titleText("Shipment Tracking")
                        Text("\(tracking.carrier) \(tracking.trackingNumber)")
                        if let url = tracking.trackingURL {
                            Button(action: {
                                openURL(url)
                            }, label: {
                                Text("Track Shipment")
                            })
                        }
                        
                    case .measurement(let measurement):
                        titleText("Measurement")
                        Text("\(measurement.value)")

                    case .paymentIdentifier(let payment):
                        titleText("Payment Identifier")
                        Text("\(payment.identifier)")

                    @unknown default:
                        EmptyView()
                    }
                }

            }
            .padding()
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .scrollTargetLayout()
            .font(.subheadline)
            .foregroundStyle(.secondary)
        }
        .navigationTitle("Detected Data")
        .navigationBarTitleDisplayMode(.large)
        .background(.yellow.opacity(0.1))


    }
    
    private func titleText(_ text: any StringProtocol) -> some View {
        Text(text)
            .fontWeight(.semibold)
            .foregroundStyle(.primary)
    }

}


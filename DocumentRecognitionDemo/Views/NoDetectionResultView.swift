//
//  NoDetectionResultView.swift
//  DocumentRecognitionDemo
//
//  Created by Itsuki on 2025/10/19.
//


import SwiftUI

struct NoDetectionResultView: View {
    var title: String
    var body: some View {
        Text(title)
            .font(.subheadline)
            .foregroundStyle(.secondary)
            .frame(maxWidth: .infinity, alignment: .leading)

    }
}

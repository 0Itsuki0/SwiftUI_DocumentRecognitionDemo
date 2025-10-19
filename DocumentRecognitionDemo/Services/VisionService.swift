//
//  VisionService.swift
//  DocumentRecognitionDemo
//
//  Created by Itsuki on 2025/10/18.
//


import Vision
import SwiftUI

nonisolated
class VisionService {
    
    // https://developer.apple.com/documentation/vision/recognizedocumentsrequest
    // An image-analysis request to scan an image of a document and provide information about its structure.
    private var recognizeDocumentRequest: RecognizeDocumentsRequest = RecognizeDocumentsRequest()
    
    // a flag to avoid processing multiple requests at once
    private var isProcessingBarcode: Bool = false
    private var isProcessingText: Bool = false


    init() {
        // configure recognizeDocumentRequest
        
        // Barcode related options
        // Boolean value that indicates whether to detect barcodes in the document.
        recognizeDocumentRequest.barcodeDetectionOptions.enabled = true
        // A Boolean value that indicates whether the request combines multiple codes. Default to false.
        recognizeDocumentRequest.barcodeDetectionOptions.coalesceCompositeSymbologies = true
        // The barcode symbologies that the request detects in an image.
        recognizeDocumentRequest.barcodeDetectionOptions.symbologies = recognizeDocumentRequest.supportedBarcodeSymbologies
        
        // text related options
        // A Boolean value that indicates whether to attempt detecting the language to use the appropriate model for recognition and language correction.
        recognizeDocumentRequest.textRecognitionOptions.automaticallyDetectLanguage = true
        // The maximum number of text candidates to return.
        recognizeDocumentRequest.textRecognitionOptions.maximumCandidateCount = 1
        // The minimum height, relative to the image height, of the text to recognize.
        // The default value is 1/32, or 0.03125.
        recognizeDocumentRequest.textRecognitionOptions.minimumTextHeightFraction = 1/32
        // An array of languages to detect, in priority order.
        recognizeDocumentRequest.textRecognitionOptions.recognitionLanguages = recognizeDocumentRequest.supportedRecognitionLanguages
        // A Boolean value that indicates whether the request applies language correction during the recognition process.
        recognizeDocumentRequest.textRecognitionOptions.useLanguageCorrection = true
    }
    
    func analyzeDocument(_ data: Data, minimumTextHeightFraction: Float) async throws -> [DocumentObservation] {
        recognizeDocumentRequest.textRecognitionOptions.minimumTextHeightFraction = minimumTextHeightFraction
        let observations: [DocumentObservation] = try await self.recognizeDocumentRequest.perform(on: data, orientation: .up)
        return observations
    }
}

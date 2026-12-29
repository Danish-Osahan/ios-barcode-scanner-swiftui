//
//  BarCodeScannerViewModel.swift
//  BarcodeScanner
//
//  Created by Danish Osahan on 26/11/25.
//

import SwiftUI

final class BarCodeScannerViewModel: ObservableObject {
    @Published var alertItem: AlertItem?
    @Published var scannedCode = ""

    var statusText: String {
        scannedCode.isEmpty ? "Scan a barcode" : "Scanned code: \(scannedCode)"
    }
    var statusColor: Color {
        scannedCode.isEmpty ? .red : .green
    }
}

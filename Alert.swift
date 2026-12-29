//
//  Alert.swift
//  BarcodeScanner
//
//  Created by Danish Osahan on 26/11/25.
//

import SwiftUI

struct AlertItem: Identifiable {
    let id = UUID()
    let title: String
    let message: String
    let dismissButton: Alert.Button
}

struct AlertContext {
    static let invaildDeviceInput = AlertItem(
        title: "Invalid Device Input",
        message: "This device does not support barcode scanning.",
        dismissButton: .default(Text("OK"))
    )
    static let invalidScannedValue = AlertItem(
        title: "Invalid Scanned Value",
        message: "Scanned value is invalid.",
        dismissButton: .default(Text("OK"))
    )
}

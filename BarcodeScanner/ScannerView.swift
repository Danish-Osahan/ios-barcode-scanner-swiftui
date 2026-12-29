//
//  ScannerView.swift
//  BarcodeScanner
//
//  Created by Danish Osahan on 23/11/25.
//

import SwiftUI

struct ScannerView: UIViewControllerRepresentable {

    typealias UIViewControllerType = ScannerVC

    @Binding var scannedCode: String
    @Binding var alertItem: AlertItem?

    func makeUIViewController(context: Context) -> ScannerVC {
        ScannerVC(scannerDelegate: context.coordinator)
    }

    func updateUIViewController(_ uiViewController: ScannerVC, context: Context)
    {}

    func makeCoordinator() -> Coordinator {
        Coordinator(scannerVC: self)
    }

    final class Coordinator: NSObject, ScannerVCDelegate {

        private let scannerVC: ScannerView

        init(scannerVC: ScannerView) {
            self.scannerVC = scannerVC
        }

        func didScan(code: String) {
            scannerVC.scannedCode = code
        }

        func didSurface(error: CameraError) {
            switch error {
            case .invaildDeviceInput:
                scannerVC.alertItem = AlertContext.invaildDeviceInput

            case .invalidScannedValue:
                scannerVC.alertItem = AlertContext.invalidScannedValue
            }
        }
    }

}

#Preview {
    //    ScannerView(scannedCode: .constant(""),alertItem:)
}

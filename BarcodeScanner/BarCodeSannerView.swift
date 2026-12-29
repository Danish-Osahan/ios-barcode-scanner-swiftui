//
//  ContentView.swift
//  BarcodeScanner
//
//  Created by Danish Osahan on 11/11/25.
//

import SwiftUI



struct BarCodeSannerView: View {

    @StateObject var viewModel = BarCodeScannerViewModel()

    var body: some View {
        NavigationView {
            VStack {
                ScannerView(scannedCode: $viewModel.scannedCode, alertItem: $viewModel.alertItem)
                    .frame(maxWidth: .infinity, maxHeight: 300)

                Spacer()
                    .frame(height: 60)

                Label("Scanned Barcode", systemImage: "barcode.viewfinder")

                Text(viewModel.statusText)
                    .bold()
                    .font(.largeTitle)
                    .foregroundColor(viewModel.statusColor)
                    .padding()

            }
            .alert(item: $viewModel.alertItem) {
                alertItem in
                Alert(
                    title: Text(alertItem.title),
                    message: Text(alertItem.message),
                    dismissButton: alertItem.dismissButton)
            }
            .navigationTitle("Barcode Scanner")
        }
    }
}

#Preview {
    BarCodeSannerView()
}

# Barcode Scanner — SwiftUI + AVFoundation

A SwiftUI iOS app that uses the device camera to scan barcodes and QR codes and shows the scanned value on screen. It follows Sean Allen's barcode scanner tutorial, which covers bridging UIKit camera code into SwiftUI.

## What it does

- Live camera preview that scans barcodes using `AVCaptureSession` and `AVCaptureMetadataOutput`.
- The scanned code is shown below the camera view, and the status text turns green once a code is read.
- Alerts for camera errors, such as a device that can't scan or an invalid scanned value.
- MVVM structure with `BarCodeScannerViewModel` (`ObservableObject`).

## Tech stack

- Swift, SwiftUI
- AVFoundation (`AVCaptureSession`, metadata output for machine-readable codes)
- UIKit `UIViewController` bridged into SwiftUI with `UIViewControllerRepresentable` and a coordinator delegate
- MVVM

## Getting started

Requirements: macOS with Xcode (the project targets iOS 18.2). Camera scanning needs a physical iPhone, because the simulator has no camera.

```bash
git clone https://github.com/Danish-Osahan/ios-barcode-scanner-swiftui.git
cd ios-barcode-scanner-swiftui
open BarcodeScanner.xcodeproj
```

Then pick an iPhone simulator and press **Cmd + R** to build and run.


## Author

Danishpreet Singh · [LinkedIn](https://www.linkedin.com/in/danishosahan/) · [Portfolio](https://danishosahan.netlify.app/)

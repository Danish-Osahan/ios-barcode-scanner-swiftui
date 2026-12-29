//
//  ScannerVC.swift
//  BarcodeScanner
//
//  Created by Danish Osahan on 11/11/25.
//

import AVFoundation
import SwiftUI

enum CameraError: String {
    case invaildDeviceInput
    case invalidScannedValue
}

protocol ScannerVCDelegate: AnyObject {
    func didScan(code: String)
    func didSurface(error: CameraError)
}

final class ScannerVC: UIViewController {

    let captureSession = AVCaptureSession()
    var previewLayer = AVCaptureVideoPreviewLayer?(nilLiteral: ())

    weak var scannerDelegate: ScannerVCDelegate?

    init(scannerDelegate: ScannerVCDelegate) {
        super.init(nibName: nil, bundle: nil)
        self.scannerDelegate = scannerDelegate
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        setUpCaptureSession()
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()

        guard let previewLayer = previewLayer else {
            scannerDelegate?.didSurface(error: .invaildDeviceInput)
            return
        }

        previewLayer.frame = view.bounds
    }

    private func setUpCaptureSession() {
        guard let videoCaptureDevice = AVCaptureDevice.default(for: .video)
        else {
            scannerDelegate?.didSurface(error: .invaildDeviceInput)
            return
        }

        let videoInput: AVCaptureDeviceInput

        do {
            try videoInput = AVCaptureDeviceInput(device: videoCaptureDevice)
        } catch {
            scannerDelegate?.didSurface(error: .invaildDeviceInput)
            return
        }

        if captureSession.canAddInput(videoInput) {
            captureSession.addInput(videoInput)
        } else {
            scannerDelegate?.didSurface(error: .invaildDeviceInput)
            return
        }

        let captureMetadataOutput = AVCaptureMetadataOutput()

        if captureSession.canAddOutput(captureMetadataOutput) {
            captureSession.addOutput(captureMetadataOutput)

            captureMetadataOutput.setMetadataObjectsDelegate(self, queue: .main)
            captureMetadataOutput.metadataObjectTypes = [.ean8, .ean13]
        } else {
            scannerDelegate?.didSurface(error: .invaildDeviceInput)
            return
        }

        previewLayer = AVCaptureVideoPreviewLayer(session: captureSession)
        previewLayer!.videoGravity = .resizeAspectFill
        view.layer.addSublayer(previewLayer!)

        captureSession.startRunning()
    }
}

extension ScannerVC: AVCaptureMetadataOutputObjectsDelegate {

    func metadataOutput(
        _ output: AVCaptureMetadataOutput,
        didOutput metadataObjects: [AVMetadataObject],
        from connection: AVCaptureConnection
    ) {
        guard
            let machineReadbleObject = metadataObjects.first
                as? AVMetadataMachineReadableCodeObject
        else {
            scannerDelegate?.didSurface(error: .invalidScannedValue)
            return
        }

        guard let barCode = machineReadbleObject.stringValue else {
            scannerDelegate?.didSurface(error: .invaildDeviceInput)
            return
        }

        scannerDelegate?.didScan(code: barCode)

    }

}

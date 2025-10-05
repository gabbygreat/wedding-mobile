import 'dart:async';

import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:signals/signals_flutter.dart';
import 'package:wedding/src/src.dart';

part 'state.dart';
part 'events.dart';
part 'viewmodel.dart';

class ScanQRCodeScreen extends StatelessWidget {
  const ScanQRCodeScreen({super.key});

  static const path = '/scan-qr-code';
  static const name = 'scan-qr-code';

  @override
  Widget build(BuildContext context) {
    final vm = _ScanQRViewModel(locator<QRCodeApiService>());

    return VmScope<_ScanQRViewModel, _ScanQREvent>(
      create: () => vm,
      selectEvents: (vm) => vm.events,
      onEvent: (context, event) async {
        switch (event) {
          case _ShowSuccessDialog(:final message):
            await showSuccessModal(context, message: message);
            vm.resumeCamera();
          case _ShowErrorDialog(:final error):
            await showFormattedError(
              context,
              error: error,
              barrierDismissible: false,
            );
            vm.resumeCamera();
        }
      },
      builder: (context, vm) {
        final state = vm.state.watch(context);

        return Scaffold(
          appBar: AppBar(
            title: const Text('Scan QR Code'),
            actions: [
              IconButton(
                onPressed: vm.toggleTorch,
                icon: Icon(state.torchOn ? Icons.flash_off : Icons.flash_on),
              ),
            ],
          ),
          body: Column(
            children: [
              Expanded(
                flex: 5,
                child: MobileScanner(
                  controller: vm.scannerController,
                  onDetect: (capture) {
                    final barcode = capture.barcodes.firstOrNull;
                    vm.processScan(barcode?.rawValue);
                  },
                ),
              ),
              Expanded(
                flex: 1,
                child: Container(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      if (state.isProcessing) ...[
                        CustomLoader.circular(),
                        const SizedBox(height: 8),
                        const Text(
                          'Processing...',
                          textAlign: TextAlign.center,
                        ),
                      ] else ...[
                        const Text(
                          'Point your camera at a QR code to scan',
                          style: TextStyle(fontSize: 16),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

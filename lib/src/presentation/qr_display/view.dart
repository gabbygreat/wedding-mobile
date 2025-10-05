import 'dart:async';

import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:signals/signals_flutter.dart';
import 'package:wedding/src/src.dart';

part 'state.dart';
part 'events.dart';
part 'viewmodel.dart';

class QRDisplayScreen extends StatelessWidget {
  final List<QRCodeDataResponse> qrData;

  const QRDisplayScreen({super.key, required this.qrData});

  @override
  Widget build(BuildContext context) {
    return VmScope<_QRViewModel, _QREvent>(
      create: () => _QRViewModel(initial: _QRState(qrData: qrData)),
      selectEvents: (vm) => vm.events,
      onEvent: (context, event) async {
        switch (event) {
          case _ShowError(:final error):
            await showFormattedError(context, error: error);
        }
      },
      builder: (context, vm) {
        final state = vm.state.watch(context);

        return Scaffold(
          appBar: AppBar(title: const Text('Generated QR Codes')),
          body: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: state.qrData.length,
            itemBuilder: (context, index) {
              final qr = state.qrData[index];

              return PhoneTile(
                data: qr,
                onPressed: () => vm.shareOnWhatsApp(context, data: qr),
              );
            },
          ),
        );
      },
    );
  }
}

void showQrDetails(
  BuildContext context, {
  required VoidCallback onPressed,
  required QRCodeDataResponse qr,
}) async {
  await showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    builder: (ctx) {
      return Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              qr.name,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              qr.phoneNumber,
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 24),
            QrImageView(
              data: qr.qrString,
              version: QrVersions.auto,
              size: 200.0,
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: onPressed,
              icon: const Icon(Icons.share),
              label: const Text('Share on WhatsApp'),
            ),
            const SizedBox(height: 12),
            Text(
              qr.isUsed
                  ? 'This code has been used'
                  : 'This QR code can only be scanned once',
              style: TextStyle(
                color: qr.isUsed ? Colors.red : Colors.orange,
                fontStyle: FontStyle.italic,
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      );
    },
  );
}

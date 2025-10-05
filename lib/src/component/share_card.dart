import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:wedding/src/src.dart';

class QRShareCard extends StatelessWidget {
  final QRCodeDataResponse data;

  const QRShareCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            data.phoneNumber,
            style: const TextStyle(fontSize: 16, color: Colors.grey),
          ),
          const SizedBox(height: 16),
          QrImageView(data: data.qrString, version: QrVersions.auto, size: 200),
          const SizedBox(height: 16),
          Text(
            data.isUsed
                ? "⚠️ This code has been used"
                : "🔒 This QR code can only be scanned once",
            style: TextStyle(
              fontStyle: FontStyle.italic,
              color: data.isUsed ? Colors.red : Colors.orange,
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:screenshot/screenshot.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:wedding/src/src.dart';
import 'package:pasteboard/pasteboard.dart';

mixin ShareWhatsApp {
  Future<void> shareOnWhatsApp(
    BuildContext context, {
    required QRCodeDataResponse data,
  }) async {
    ScreenshotController screenshotController = ScreenshotController();

    final image = await screenshotController.captureFromWidget(
      QRShareCard(data: data),
      pixelRatio: 3.0,
      // context: context,
    );

    final phoneNumber = data.phoneNumber;

    final message = "Hi\nHere's your QR code for verification.\n";
    final url =
        'https://wa.me/$phoneNumber?text=${Uri.encodeComponent(message)}';

    await Pasteboard.writeImage(image);
    final uri = Uri.parse(url);
    await launchUrl(uri);
  }
}

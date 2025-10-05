import 'dart:math';
import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:wedding/src/src.dart';

void kLog(Object message, {StackTrace? stackTrace}) {
  if (kDebugMode) {
    debugPrint('$message');
    if (stackTrace != null) {
      debugPrint('[STACK TRACE] => $stackTrace');
    }
  }
}

Future<void> showFormattedError(
  BuildContext context, {
  required Object error,
  StackTrace? trace,
  bool barrierDismissible = true,
  DialogErrorType? errorType,
}) async {
  final formattedError = ApiFormatter.format(
    error,
    trace: trace,
    errorType: errorType,
  );

  String? imagePath = switch (formattedError.type) {
    DialogErrorType.cancelledError => null,
    DialogErrorType.info => Assets.animation.info,
    DialogErrorType.error => Assets.animation.error,
    DialogErrorType.noInternet => Assets.animation.noInternet,
    DialogErrorType.auth => Assets.animation.error,
  };

  await showDialog(
    context: context,
    barrierDismissible: barrierDismissible,
    builder: (context) {
      return PopScope(
        canPop: barrierDismissible,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Dialog(
            shape: BeveledRectangleBorder(),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: MediaQuery.sizeOf(context).width * 0.4,
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 12,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    10.sbH,
                    if (imagePath != null) ...[
                      LottieBuilder.asset(
                        imagePath,
                        height: 100,
                        fit: BoxFit.fill,
                        width: 100,
                      ),
                      5.sbH,
                    ],
                    Flexible(
                      child: SingleChildScrollView(
                        child: Text(
                          formattedError.message,
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                    20.sbH,
                    AppButton.fill(
                      label: 'Okay',
                      onPressed: () {
                        Navigator.of(context).pop(true);
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    },
  );
}

Future<bool?> showSuccessModal(
  BuildContext context, {
  required String message,
  String? title,
  Widget? icon,
  CrossAxisAlignment crossAxisAlignment = CrossAxisAlignment.center,
  VoidCallback? onDone,
  bool barrierDismissible = true,
}) async {
  return showAdaptiveDialog(
    barrierDismissible: barrierDismissible,
    context: context,
    builder: (context) {
      return PopScope(
        canPop: barrierDismissible,
        child: Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.spMin),
          ),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: min(500, MediaQuery.sizeOf(context).width),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 16.spMin,
                vertical: 20.spMin,
              ),
              child: Column(
                crossAxisAlignment: crossAxisAlignment,
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (icon != null) ...[icon, 16.sbH],
                  if (title != null) ...[Text(title), 8.sbH],
                  Text(message),
                  LottieBuilder.asset(Assets.animation.confetti, height: 100),
                  24.sbH,
                  AppButton.fill(
                    label: 'Done',
                    onPressed: onDone ?? () => Navigator.pop(context, false),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    },
  );
}

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:wedding/src/component/app_button.dart';
import 'package:wedding/src/extension/extension.dart';
import 'package:wedding/src/utility/custom_exception.dart';
import 'package:wedding/src/utility/error_formatter.dart';
import 'package:wedding/src/utility/error_model.dart';
import 'package:signals/signals.dart';

class ErrorScreen<T extends FutureSignal> extends StatefulWidget {
  final Object error;
  final StackTrace trace;
  final T signal;

  const ErrorScreen({
    super.key,
    required this.error,
    required this.signal,
    required this.trace,
  });

  @override
  State<ErrorScreen> createState() => _ErrorScreenState();
}

class _ErrorScreenState extends State<ErrorScreen> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildErrorMessage(),
            20.sbH,
            _buildRetryButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorMessage() {
    return ErrorModal(
      error: widget.error,
      trace: widget.trace,
      showButton: false,
      height: 200,
    );
  }

  Widget _buildRetryButton() {
    if (widget.error is DioException) {
      DioException dioError = widget.error as DioException;
      if (kDebugMode) {
        return AppButton.fill(
          label: 'Retry',
          onPressed: () {
            try {
              widget.signal.reload();
            } catch (_) {}
          },
          expands: false,
        );
      }
      if (dioError.response?.statusCode == 404) {
        return const SizedBox.shrink();
      } else if (dioError.response?.statusCode == 401) {
        return const SizedBox.shrink();
      }
    } else if (widget.error is CustomException) {
      return const SizedBox.shrink();
    }
    return AppButton.fill(
      label: 'Retry',
      onPressed: () {
        try {
          widget.signal.reload();
        } catch (_) {}
      },
      expands: false,
    );
  }
}

class ErrorModal extends StatelessWidget {
  final Object error;
  final StackTrace trace;
  final double? height;
  final bool showButton;
  const ErrorModal({
    super.key,
    required this.trace,
    required this.error,
    this.showButton = true,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    ErrorModel appError = ApiFormatter.format(error, trace: trace);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Center(child: Text(appError.message, textAlign: TextAlign.center)),
      ],
    );
  }
}

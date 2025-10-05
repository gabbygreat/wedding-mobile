part of 'view.dart';

sealed class _ScanQREvent {}

class _ShowSuccessDialog extends _ScanQREvent {
  final String message;
  _ShowSuccessDialog(this.message);
}

class _ShowErrorDialog extends _ScanQREvent {
  final Object error;
  _ShowErrorDialog(this.error);
}

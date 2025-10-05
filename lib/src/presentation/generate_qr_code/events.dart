part of 'view.dart';

sealed class _GenerateQRCodeEvent {}

class _ShowError extends _GenerateQRCodeEvent {
  final Object error;
  _ShowError(this.error);
}

class _NavigateToQRCode extends _GenerateQRCodeEvent {
  final List<QRCodeDataResponse> qrData;

  _NavigateToQRCode({required this.qrData});
}

part of 'view.dart';

class _ScanQRState {
  final bool isProcessing;
  final String? scanResult;
  final bool torchOn;

  const _ScanQRState({
    this.isProcessing = false,
    this.scanResult,
    this.torchOn = false,
  });

  _ScanQRState copyWith({
    bool? isProcessing,
    String? scanResult,
    bool? torchOn,
  }) {
    return _ScanQRState(
      isProcessing: isProcessing ?? this.isProcessing,
      scanResult: scanResult ?? this.scanResult,
      torchOn: torchOn ?? this.torchOn,
    );
  }
}

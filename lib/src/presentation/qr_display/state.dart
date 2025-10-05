part of 'view.dart';

class _QRState {
  final List<QRCodeDataResponse> qrData;

  const _QRState({required this.qrData});

  _QRState copyWith({List<QRCodeDataResponse>? qrData}) {
    return _QRState(qrData: qrData ?? this.qrData);
  }
}

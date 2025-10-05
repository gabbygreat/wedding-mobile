part of 'view.dart';

class _ScanQRViewModel implements Disposable {
  _ScanQRViewModel(this._apiService, {_ScanQRState? initial})
    : state = signal<_ScanQRState>(initial ?? const _ScanQRState());

  final QRCodeApiService _apiService;

  final _events = StreamController<_ScanQREvent>();
  Stream<_ScanQREvent> get events => _events.stream;

  final Signal<_ScanQRState> state;
  _ScanQRState get _state => state.value;

  MobileScannerController scannerController = MobileScannerController();

  Future<void> toggleTorch() async {
    state.value = _state.copyWith(torchOn: !_state.torchOn);
  }

  Future<void> processScan(String? qrString) async {
    if (_state.isProcessing || qrString == null) return;

    state.value = _state.copyWith(isProcessing: true);

    try {
      await scannerController.stop();
      await _apiService.scanQRCode(qrString: qrString);
      _events.add(_ShowSuccessDialog('QR Code scanned successfully!'));
    } catch (e) {
      _events.add(_ShowErrorDialog(e));
    } finally {
      state.value = _state.copyWith(isProcessing: false);
    }
  }

  void resumeCamera() async {
    try {
      await scannerController.start();
    } catch (e) {
      scannerController = MobileScannerController();
      await scannerController.start();
    }
  }

  @override
  void dispose() {
    scannerController.dispose();
    _events.close();
  }
}

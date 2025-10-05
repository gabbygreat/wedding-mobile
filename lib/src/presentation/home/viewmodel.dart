part of 'view.dart';

class _ScopeViewModel implements Disposable {
  final _events = StreamController<_ScopeEvent>();
  Stream<_ScopeEvent> get events => _events.stream;

  void goToGenerateCode() {
    _events.add(_NavigateToGenerateQRCode());
  }

  void goToViewGeneratedCodes() {
    _events.add(_NavigateToViewGeneratedCode());
  }

  void goToScanQRCode() {
    _events.add(_NavigateToScanQRCode());
  }

  @override
  void dispose() {
    _events.close();
  }
}

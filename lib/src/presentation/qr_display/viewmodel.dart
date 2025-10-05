part of 'view.dart';

class _QRViewModel with ShareWhatsApp implements Disposable {
  _QRViewModel({required _QRState initial}) : state = signal<_QRState>(initial);

  final _events = StreamController<_QREvent>();
  Stream<_QREvent> get events => _events.stream;

  final Signal<_QRState> state;

  @override
  void dispose() {
    _events.close();
  }
}

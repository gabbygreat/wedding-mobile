part of 'view.dart';

class _GeneratedCodesViewModel with ShareWhatsApp implements Disposable {
  _GeneratedCodesViewModel(this.apiService, {_GeneratedCodesState? initial})
    : state = signal<_GeneratedCodesState>(
        initial ?? const _GeneratedCodesState(),
      ) {
    pagination = DefaultPagination();
  }

  final QRCodeApiService apiService;
  late final DefaultPagination pagination;

  final _events = StreamController<_GeneratedCodesEvent>();
  Stream<_GeneratedCodesEvent> get events => _events.stream;

  final Signal<_GeneratedCodesState> state;

  @override
  void dispose() {
    _events.close();
  }
}

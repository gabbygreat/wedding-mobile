part of 'view.dart';

class _GeneratedCodesState {
  final bool loading;
  final List<QRCodeDataResponse> codes;

  const _GeneratedCodesState({this.loading = true, this.codes = const []});

  _GeneratedCodesState copyWith({
    bool? loading,
    List<QRCodeDataResponse>? codes,
  }) {
    return _GeneratedCodesState(
      loading: loading ?? this.loading,
      codes: codes ?? this.codes,
    );
  }
}

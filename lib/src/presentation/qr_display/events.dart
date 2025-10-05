part of 'view.dart';

sealed class _QREvent {}

class _ShowError extends _QREvent {
  final Object error;
  _ShowError(this.error);
}

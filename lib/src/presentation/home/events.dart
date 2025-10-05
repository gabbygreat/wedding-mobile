part of 'view.dart';

sealed class _ScopeEvent {}

class _NavigateToGenerateQRCode extends _ScopeEvent {}

class _NavigateToViewGeneratedCode extends _ScopeEvent {}

class _NavigateToScanQRCode extends _ScopeEvent {}

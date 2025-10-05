import 'package:go_router/go_router.dart';
import 'package:wedding/src/src.dart';

final GoRouter routes = GoRouter(
  debugLogDiagnostics: true,
  initialLocation: HomeScreen.path,
  routes: <RouteBase>[
    GoRoute(
      path: HomeScreen.path,
      name: HomeScreen.name,
      builder: (context, state) => HomeScreen(key: state.pageKey),
    ),
    GoRoute(
      path: GenerateQRCodeScreen.path,
      name: GenerateQRCodeScreen.name,
      builder: (context, state) => GenerateQRCodeScreen(key: state.pageKey),
    ),
    GoRoute(
      path: GeneratedCodesScreen.path,
      name: GeneratedCodesScreen.name,
      builder: (context, state) => GeneratedCodesScreen(key: state.pageKey),
    ),
    GoRoute(
      path: ScanQRCodeScreen.path,
      name: ScanQRCodeScreen.name,
      builder: (context, state) => ScanQRCodeScreen(key: state.pageKey),
    ),
  ],
);

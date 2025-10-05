import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:wedding/src/requests/qr_code/network_client.dart';
import 'package:wedding/src/requests/qr_code/network_service.dart';
import 'package:wedding/src/services/api_client/app_dio.dart';
import 'package:wedding/src/services/navigation/go_router_navigation.dart';
import 'package:wedding/src/services/navigation/navigation_service.dart';

final locator = GetIt.instance;

Future<void> setupDeps() async {
  locator
    // Register Navigation dependency
    ..registerSingleton<NavigationService>(GoRouterNavigationService())
    // Register async dependencies
    ..registerSingletonAsync<Dio>(() async => AppDio.getInstance())
    // API SERVICE
    ..registerSingletonAsync<QRCodeApiService>(
      () async => DefaultQRCodeApiService(QRCodeApiClient(locator<Dio>())),
      dependsOn: [Dio],
    );
  await locator.allReady();
}

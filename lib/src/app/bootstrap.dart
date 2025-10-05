import 'dart:async';
import 'package:flutter/material.dart';
import 'package:wedding/src/services/di.dart';
import 'package:wedding/src/utility/functions.dart';

Future<void> bootstrap(FutureOr<Widget> Function() builder) async {
  return runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();

      await setupDeps();
      runApp(await builder());
    },
    (error, stackTrace) =>
        kLog('[Run Zoned Guarded] $error', stackTrace: stackTrace),
  );
}

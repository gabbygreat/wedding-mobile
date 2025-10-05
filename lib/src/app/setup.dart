import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wedding/src/app/routes.dart';

class WeddingApp extends StatefulWidget {
  const WeddingApp({super.key});

  @override
  State<WeddingApp> createState() => _WeddingAppState();
}

class _WeddingAppState extends State<WeddingApp> {
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(393, 852),
      builder: (context, _) {
        return MaterialApp.router(
          title: 'title',
          routerConfig: routes,
          theme: ThemeData(useMaterial3: false),
        );
      },
    );
  }
}

import 'package:flutter/cupertino.dart';
import 'package:wedding/src/theme/app_color.dart';

class CustomLoader extends StatelessWidget {
  final double? radius;
  const CustomLoader._({this.radius});

  factory CustomLoader.circular({double? radius}) {
    return CustomLoader._(radius: radius);
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: CupertinoActivityIndicator(
        color: AppColors.blue600,
        radius: radius ?? 15,
      ),
    );
  }
}

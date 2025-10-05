import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:wedding/src/src.dart';

class EmptyContent extends StatelessWidget {
  final String? animation;
  final String? text;
  final String? description;
  final void Function()? onTap;
  final double? height;
  const EmptyContent({
    super.key,
    this.animation,
    this.text,
    this.description,
    this.height,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: SizedBox(
        width: 250.spMin,
        height: height,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            LottieBuilder.asset(Assets.animation.empty),
            8.sbH,
            Text(text ?? 'Nothing to see here', textAlign: TextAlign.center),
            if (description != null) ...[
              10.sbH,
              Text(description!, textAlign: TextAlign.center),
            ],
            if (onTap != null) ...[
              24.sbH,
              AppButton.fill(label: 'Add an item', onPressed: onTap),
            ],
          ],
        ),
      ),
    );
  }
}

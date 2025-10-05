import 'dart:math';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

extension NumExtension on num {
  SizedBox get sbH => SizedBox(height: spMin);
  Widget get sliverbH => SliverToBoxAdapter(child: SizedBox(height: spMin));
  SizedBox get sbW => SizedBox(width: spMin);
  Widget get sliverbW => SliverToBoxAdapter(child: SizedBox(width: spMin));
  double get toRadians => this * (pi / 180.0);

  String formatBytes([int decimals = 2]) {
    if (this == 0) return "0 B";
    const suffixes = ["B", "KB", "MB", "GB", "TB"];
    final i = (this == 0) ? 0 : (math.log(this) / math.log(1024)).floor();
    final size = this / math.pow(1024, i);
    return "${size.toStringAsFixed(decimals)} ${suffixes[i]}";
  }
}

import 'package:flutter/material.dart';

extension TimeOfDayExtension on TimeOfDay {
  String toStr() {
    final h = hour.toString().padLeft(2, '0');
    final m = minute.toString().padLeft(2, '0');
    return '$h:$m';
  }

  TimeOfDay fromStr(String str) {
    final parts = str.split(':');
    return TimeOfDay(
      hour: int.parse(parts.first),
      minute: int.parse(parts.last),
    );
  }

  String toFormattedString() {
    final hour = hourOfPeriod == 0 ? 12 : hourOfPeriod;
    final min_ = minute.toString().padLeft(2, '0');
    final period_ = period == DayPeriod.am ? 'AM' : 'PM';
    return '${hour.toString().padLeft(2, '0')}:$min_$period_';
  }
}

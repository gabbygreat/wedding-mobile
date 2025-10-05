import 'package:flutter/material.dart';
import 'package:signals/signals.dart';
import 'package:wedding/src/component/custom_loader.dart';
import 'package:wedding/src/component/empty.dart';
import 'package:wedding/src/component/error.dart';

extension AsyncStateExt<T> on AsyncState<T> {
  Widget when({
    required FutureSignal<T> signalState,
    required AsyncDataBuilder<Widget, T> data,
    bool isSliver = false,
    Widget? loading,
    Widget? emptyScreen,
    Widget Function(Object, StackTrace)? errorWidget,
    bool maintainState = false,
  }) {
    late Widget loadIndicator;
    if (loading != null) {
      loadIndicator = loading;
    } else if (isSliver) {
      loadIndicator = SliverToBoxAdapter(child: CustomLoader.circular());
    } else {
      loadIndicator = CustomLoader.circular();
    }
    if (isRefreshing || isReloading || isLoading) {
      if (maintainState && hasValue) {
        return data(value as T);
      }
      return loadIndicator;
    }
    if (hasValue) {
      if (value is List && (value as List).isEmpty) {
        final empty = emptyScreen ?? EmptyContent();
        if (isSliver) {
          return SliverToBoxAdapter(child: empty);
        }
        return empty;
      }
      return data(value as T);
    }
    if (hasError) {
      if (errorWidget != null) {
        return errorWidget(error!, stackTrace!);
      }
      if (isSliver) {
        return SliverToBoxAdapter(
          child: ErrorScreen(
            error: error!,
            signal: signalState,
            trace: stackTrace!,
          ),
        );
      }
      return ErrorScreen(
        error: error!,
        signal: signalState,
        trace: stackTrace!,
      );
    }

    return loadIndicator;
  }
}

import 'dart:async';
import 'package:flutter/widgets.dart';

abstract class Disposable {
  void dispose();
}

class VmScope<VM, E> extends StatefulWidget {
  const VmScope({
    super.key,
    required this.create,
    required this.builder,
    this.selectEvents,
    this.onEvent,
    this.onDispose,
    this.onInit,
  });

  /// Factory to create your ViewModel
  final VM Function() create;

  /// Build the UI with the created ViewModel
  final Widget Function(BuildContext context, VM vm) builder;

  /// Given the VM, return its event stream (optional if you don’t use events)
  final Stream<E> Function(VM vm)? selectEvents;

  /// Handle events (snackbars, navigation, etc.)
  final void Function(BuildContext context, E event)? onEvent;

  /// Custom disposer (if VM isn’t `Disposable`)
  final void Function(VM vm)? onDispose;

  /// Custom disposer (if VM isn’t `Disposable`)
  final void Function()? onInit;

  @override
  State<VmScope<VM, E>> createState() => _VmScopeState<VM, E>();
}

class _VmScopeState<VM, E> extends State<VmScope<VM, E>> {
  late final VM _vm;
  StreamSubscription<E>? _sub;

  @override
  void initState() {
    super.initState();
    _vm = widget.create();

    if (widget.selectEvents != null && widget.onEvent != null) {
      _sub = widget.selectEvents!(_vm).listen((event) {
        if (!mounted) return;
        widget.onEvent!(context, event);
      });
    }
    widget.onInit?.call();
  }

  @override
  void dispose() {
    _sub?.cancel();
    if (widget.onDispose != null) {
      widget.onDispose?.call(_vm);
    } else if (_vm is Disposable) {
      (_vm as Disposable).dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.builder(context, _vm);
}

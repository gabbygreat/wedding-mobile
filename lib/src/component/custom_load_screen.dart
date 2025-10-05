import 'package:flutter/material.dart';
import 'package:wedding/src/component/custom_loader.dart';

/// States (similar to your sealed class in Compose)
abstract class CustomLoadScreenUiState<T> {
  const CustomLoadScreenUiState();
}

class SuccessLoadState<T> extends CustomLoadScreenUiState<T> {
  final T data;
  const SuccessLoadState(this.data);
}

class LoadingLoadState<T> extends CustomLoadScreenUiState<T> {
  const LoadingLoadState();
}

class InitialLoadState<T> extends CustomLoadScreenUiState<T> {
  const InitialLoadState();
}

class ErrorLoadState<T> extends CustomLoadScreenUiState<T> {
  final Object? error;
  const ErrorLoadState(this.error);
}

/// The reusable widget
class CustomLoadScreen<T> extends StatelessWidget {
  final CustomLoadScreenUiState<T> contentState;
  final VoidCallback onReload;
  final Widget Function(T data) content;
  final Widget Function()? loading;
  final Widget Function(Object? error)? doError;
  final bool isSliver;

  const CustomLoadScreen({
    super.key,
    required this.contentState,
    required this.onReload,
    required this.content,
    this.loading,
    this.doError,
    this.isSliver = false,
  });

  @override
  Widget build(BuildContext context) {
    return switch (contentState) {
      LoadingLoadState<T>() || InitialLoadState<T>() =>
        isSliver
            ? SliverToBoxAdapter(child: CustomLoader.circular())
            : CustomLoader.circular(),

      ErrorLoadState<T>(:final error) =>
        isSliver
            ? SliverToBoxAdapter(
                child: _DefaultErrorSection(error: error, onReload: onReload),
              )
            : _DefaultErrorSection(error: error, onReload: onReload),

      SuccessLoadState<T>(:final data) => content(data),

      _ => const SizedBox.shrink(),
    };
  }
}

/// Default error widget (like your ErrorSection)
class _DefaultErrorSection extends StatelessWidget {
  final Object? error;
  final VoidCallback onReload;

  const _DefaultErrorSection({required this.error, required this.onReload});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            error?.toString() ?? "Something went wrong",
            style: const TextStyle(color: Colors.red),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          ElevatedButton.icon(
            icon: const Icon(Icons.refresh),
            label: const Text("Retry"),
            onPressed: onReload,
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:task_manager/core/shared/widgets/loading_indicator.dart';
 
class LoadingOverlay extends StatelessWidget {
  final bool isLoading;
  final Widget child;

  const LoadingOverlay({
    super.key,
    required this.isLoading,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        child,
        isLoading
            ? Container(
                color: Colors.black.withValues(
                  alpha: 0.8,
                ), // Semi-transparent overlay
                child: const LoadingIndicator(),
              )
            : const SizedBox.shrink(), // If not loading, don't show the overlay
      ],
    );
  }
}

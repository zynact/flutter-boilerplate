import 'package:flutter/material.dart';

import 'empty_state.dart';

class ErrorState extends StatelessWidget {
  const ErrorState({
    super.key,
    required this.title,
    this.message,
    this.retryLabel,
    this.onRetry,
  });

  final String title;
  final String? message;
  final String? retryLabel;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) => EmptyState(
    title: title,
    message: message,
    icon: Icons.error_outline,
    actionLabel: retryLabel,
    onAction: onRetry,
  );
}

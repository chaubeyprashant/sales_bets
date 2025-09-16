import 'package:flutter/material.dart';
import '../../constants/app_constants.dart';

class StreamDetailScreen extends StatelessWidget {
  final String streamId;

  const StreamDetailScreen({
    super.key,
    required this.streamId,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Live Stream'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.live_tv,
              size: 80,
              color: isDark
                  ? AppConstants.darkTextTertiary
                  : AppConstants.textTertiary,
            ),
            const SizedBox(height: AppConstants.spacingL),
            Text(
              'Stream Detail Screen',
              style: theme.textTheme.headlineMedium?.copyWith(
                color: isDark
                    ? AppConstants.darkTextPrimary
                    : AppConstants.textPrimary,
              ),
            ),
            const SizedBox(height: AppConstants.spacingM),
            Text(
              'Stream ID: $streamId',
              style: theme.textTheme.bodyLarge?.copyWith(
                color: isDark
                    ? AppConstants.darkTextSecondary
                    : AppConstants.textSecondary,
              ),
            ),
            const SizedBox(height: AppConstants.spacingM),
            Text(
              'Coming Soon',
              style: theme.textTheme.bodyLarge?.copyWith(
                color: isDark
                    ? AppConstants.darkTextSecondary
                    : AppConstants.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../../constants/app_constants.dart';

class TeamDetailScreen extends StatelessWidget {
  final String teamId;

  const TeamDetailScreen({
    super.key,
    required this.teamId,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Team Details'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.groups,
              size: 80,
              color: isDark
                  ? AppConstants.darkTextTertiary
                  : AppConstants.textTertiary,
            ),
            const SizedBox(height: AppConstants.spacingL),
            Text(
              'Team Detail Screen',
              style: theme.textTheme.headlineMedium?.copyWith(
                color: isDark
                    ? AppConstants.darkTextPrimary
                    : AppConstants.textPrimary,
              ),
            ),
            const SizedBox(height: AppConstants.spacingM),
            Text(
              'Team ID: $teamId',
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

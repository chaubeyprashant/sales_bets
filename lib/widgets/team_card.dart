import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../constants/app_constants.dart';

class TeamCard extends StatelessWidget {
  final String teamId;
  final String name;
  final double winRate;
  final int followers;
  final bool isLive;
  final String? logoUrl;

  const TeamCard({
    super.key,
    required this.teamId,
    required this.name,
    required this.winRate,
    required this.followers,
    required this.isLive,
    this.logoUrl,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Card(
      margin: const EdgeInsets.only(right: AppConstants.spacingM),
      child: InkWell(
        onTap: () {
          context.go('/team/$teamId');
        },
        borderRadius: BorderRadius.circular(AppConstants.radiusM),
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.spacingM),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Team header
              Row(
                children: [
                  // Team logo
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppConstants.primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: logoUrl != null
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: Image.network(
                              logoUrl!,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return const Icon(
                                  Icons.groups,
                                  color: AppConstants.primaryColor,
                                  size: 20,
                                );
                              },
                            ),
                          )
                        : const Icon(
                            Icons.groups,
                            color: AppConstants.primaryColor,
                            size: 20,
                          ),
                  ),

                  const SizedBox(width: AppConstants.spacingM),

                  // Team name and live indicator
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          name,
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: isDark
                                ? AppConstants.darkTextPrimary
                                : AppConstants.textPrimary,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        if (isLive)
                          Container(
                            margin: const EdgeInsets.only(
                                top: AppConstants.spacingXS),
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppConstants.spacingS,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: AppConstants.errorColor,
                              borderRadius:
                                  BorderRadius.circular(AppConstants.radiusS),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  width: 6,
                                  height: 6,
                                  decoration: const BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: AppConstants.spacingXS),
                                const Text(
                                  'LIVE',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: AppConstants.spacingM),

              // Team stats
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Win rate
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Win Rate',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: isDark
                              ? AppConstants.darkTextTertiary
                              : AppConstants.textTertiary,
                        ),
                      ),
                      Text(
                        '${winRate.toStringAsFixed(1)}%',
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: AppConstants.successColor,
                        ),
                      ),
                    ],
                  ),

                  // Followers
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'Followers',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: isDark
                              ? AppConstants.darkTextTertiary
                              : AppConstants.textTertiary,
                        ),
                      ),
                      Text(
                        _formatNumber(followers),
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: isDark
                              ? AppConstants.darkTextPrimary
                              : AppConstants.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatNumber(int number) {
    if (number >= 1000000) {
      return '${(number / 1000000).toStringAsFixed(1)}M';
    } else if (number >= 1000) {
      return '${(number / 1000).toStringAsFixed(1)}K';
    } else {
      return number.toString();
    }
  }
}

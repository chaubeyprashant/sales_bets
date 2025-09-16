import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../constants/app_constants.dart';

class StreamCard extends StatelessWidget {
  final String streamId;
  final String title;
  final int viewers;
  final String teamName;
  final String? thumbnailUrl;

  const StreamCard({
    super.key,
    required this.streamId,
    required this.title,
    required this.viewers,
    required this.teamName,
    this.thumbnailUrl,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Card(
      margin: const EdgeInsets.only(right: AppConstants.spacingM),
      child: InkWell(
        onTap: () {
          context.go('/stream/$streamId');
        },
        borderRadius: BorderRadius.circular(AppConstants.radiusM),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Stream thumbnail
            Container(
              height: 100,
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppConstants.darkBackground,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(AppConstants.radiusM),
                  topRight: Radius.circular(AppConstants.radiusM),
                ),
              ),
              child: Stack(
                children: [
                  // Thumbnail image
                  if (thumbnailUrl != null)
                    ClipRRect(
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(AppConstants.radiusM),
                        topRight: Radius.circular(AppConstants.radiusM),
                      ),
                      child: Image.network(
                        thumbnailUrl!,
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: 100,
                        errorBuilder: (context, error, stackTrace) {
                          return _buildPlaceholder();
                        },
                      ),
                    )
                  else
                    _buildPlaceholder(),

                  // Live indicator
                  Positioned(
                    top: AppConstants.spacingS,
                    left: AppConstants.spacingS,
                    child: Container(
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
                  ),

                  // Viewers count
                  Positioned(
                    top: AppConstants.spacingS,
                    right: AppConstants.spacingS,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppConstants.spacingS,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.7),
                        borderRadius:
                            BorderRadius.circular(AppConstants.radiusS),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.visibility,
                            color: Colors.white,
                            size: 12,
                          ),
                          const SizedBox(width: AppConstants.spacingXS),
                          Text(
                            _formatNumber(viewers),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Stream info
            Padding(
              padding: const EdgeInsets.all(AppConstants.spacingM),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Stream title
                  Text(
                    title,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: isDark
                          ? AppConstants.darkTextPrimary
                          : AppConstants.textPrimary,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),

                  const SizedBox(height: AppConstants.spacingS),

                  // Team name
                  Text(
                    teamName,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: isDark
                          ? AppConstants.darkTextSecondary
                          : AppConstants.textSecondary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlaceholder() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppConstants.primaryColor,
            AppConstants.secondaryColor,
          ],
        ),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(AppConstants.radiusM),
          topRight: Radius.circular(AppConstants.radiusM),
        ),
      ),
      child: const Center(
        child: Icon(
          Icons.live_tv,
          size: 40,
          color: Colors.white,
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

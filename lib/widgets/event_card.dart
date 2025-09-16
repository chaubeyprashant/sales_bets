import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../constants/app_constants.dart';

class EventCard extends StatelessWidget {
  final String eventId;
  final String title;
  final String description;
  final int prizePool;
  final int participants;
  final String timeLeft;
  final String? imageUrl;

  const EventCard({
    super.key,
    required this.eventId,
    required this.title,
    required this.description,
    required this.prizePool,
    required this.participants,
    required this.timeLeft,
    this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Card(
      margin: const EdgeInsets.only(right: AppConstants.spacingM),
      child: InkWell(
        onTap: () {
          context.go('/event/$eventId');
        },
        borderRadius: BorderRadius.circular(AppConstants.radiusM),
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.spacingM),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Event image placeholder
              Container(
                height: 100,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppConstants.primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppConstants.radiusS),
                ),
                child: imageUrl != null
                    ? ClipRRect(
                        borderRadius:
                            BorderRadius.circular(AppConstants.radiusS),
                        child: Image.network(
                          imageUrl!,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return _buildPlaceholder();
                          },
                        ),
                      )
                    : _buildPlaceholder(),
              ),

              const SizedBox(height: AppConstants.spacingM),

              // Event title
              Text(
                title,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: isDark
                      ? AppConstants.darkTextPrimary
                      : AppConstants.textPrimary,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),

              const SizedBox(height: AppConstants.spacingS),

              // Event description
              Text(
                description,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: isDark
                      ? AppConstants.darkTextSecondary
                      : AppConstants.textSecondary,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),

              const Spacer(),

              // Event stats
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Prize pool
                  Row(
                    children: [
                      Icon(
                        Icons.emoji_events,
                        size: 16,
                        color: AppConstants.warningColor,
                      ),
                      const SizedBox(width: AppConstants.spacingXS),
                      Text(
                        '\$${prizePool.toString()}',
                        style: theme.textTheme.bodySmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: AppConstants.warningColor,
                        ),
                      ),
                    ],
                  ),

                  // Time left
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppConstants.spacingS,
                      vertical: AppConstants.spacingXS,
                    ),
                    decoration: BoxDecoration(
                      color: AppConstants.errorColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(AppConstants.radiusS),
                    ),
                    child: Text(
                      timeLeft,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: AppConstants.errorColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: AppConstants.spacingS),

              // Participants count
              Row(
                children: [
                  Icon(
                    Icons.people,
                    size: 16,
                    color: isDark
                        ? AppConstants.darkTextTertiary
                        : AppConstants.textTertiary,
                  ),
                  const SizedBox(width: AppConstants.spacingXS),
                  Text(
                    '$participants participants',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: isDark
                          ? AppConstants.darkTextTertiary
                          : AppConstants.textTertiary,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPlaceholder() {
    return const Center(
      child: Icon(
        Icons.event,
        size: 40,
        color: AppConstants.primaryColor,
      ),
    );
  }
}

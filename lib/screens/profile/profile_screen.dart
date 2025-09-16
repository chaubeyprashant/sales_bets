import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../constants/app_constants.dart';
import '../../providers/auth_provider.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final user = ref.watch(currentUserProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await ref.read(authControllerProvider.notifier).signOut();
              if (context.mounted) {
                context.go('/login');
              }
            },
          ),
        ],
      ),
      body: user == null
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(AppConstants.spacingL),
              child: Column(
                children: [
                  // Profile header
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(AppConstants.spacingL),
                      child: Column(
                        children: [
                          // Profile picture
                          CircleAvatar(
                            radius: 50,
                            backgroundColor:
                                AppConstants.primaryColor.withOpacity(0.1),
                            backgroundImage: user.photoUrl != null
                                ? NetworkImage(user.photoUrl!)
                                : null,
                            child: user.photoUrl == null
                                ? const Icon(
                                    Icons.person,
                                    size: 50,
                                    color: AppConstants.primaryColor,
                                  )
                                : null,
                          ),

                          const SizedBox(height: AppConstants.spacingL),

                          // User name
                          Text(
                            user.displayName,
                            style: theme.textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: isDark
                                  ? AppConstants.darkTextPrimary
                                  : AppConstants.textPrimary,
                            ),
                          ),

                          const SizedBox(height: AppConstants.spacingS),

                          // User email
                          Text(
                            user.email,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: isDark
                                  ? AppConstants.darkTextSecondary
                                  : AppConstants.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: AppConstants.spacingL),

                  // Stats cards
                  Row(
                    children: [
                      Expanded(
                        child: _buildStatCard(
                          context,
                          'Credits',
                          user.credits.toString(),
                          Icons.account_balance_wallet,
                          AppConstants.primaryColor,
                        ),
                      ),
                      const SizedBox(width: AppConstants.spacingM),
                      Expanded(
                        child: _buildStatCard(
                          context,
                          'Winnings',
                          user.totalWinnings.toString(),
                          Icons.trending_up,
                          AppConstants.successColor,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: AppConstants.spacingL),

                  // Following teams
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(AppConstants.spacingL),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Following Teams',
                            style: theme.textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: isDark
                                  ? AppConstants.darkTextPrimary
                                  : AppConstants.textPrimary,
                            ),
                          ),
                          const SizedBox(height: AppConstants.spacingM),
                          Text(
                            '${user.followingTeams.length} teams',
                            style: theme.textTheme.bodyLarge?.copyWith(
                              color: isDark
                                  ? AppConstants.darkTextSecondary
                                  : AppConstants.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: AppConstants.spacingL),

                  // Achievements
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(AppConstants.spacingL),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Achievements',
                            style: theme.textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: isDark
                                  ? AppConstants.darkTextPrimary
                                  : AppConstants.textPrimary,
                            ),
                          ),
                          const SizedBox(height: AppConstants.spacingM),
                          if (user.achievements.isEmpty)
                            Text(
                              'No achievements yet',
                              style: theme.textTheme.bodyLarge?.copyWith(
                                color: isDark
                                    ? AppConstants.darkTextSecondary
                                    : AppConstants.textSecondary,
                              ),
                            )
                          else
                            Wrap(
                              spacing: AppConstants.spacingM,
                              runSpacing: AppConstants.spacingM,
                              children: user.achievements.map((achievement) {
                                return Container(
                                  width: 60,
                                  height: 60,
                                  decoration: BoxDecoration(
                                    gradient: const LinearGradient(
                                      colors: [
                                        AppConstants.primaryColor,
                                        AppConstants.secondaryColor,
                                      ],
                                    ),
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                  child: const Icon(
                                    Icons.star,
                                    color: Colors.white,
                                    size: 30,
                                  ),
                                );
                              }).toList(),
                            ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildStatCard(
    BuildContext context,
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.spacingL),
        child: Column(
          children: [
            Icon(icon, color: color, size: 32),
            const SizedBox(height: AppConstants.spacingM),
            Text(
              value,
              style: theme.textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: isDark
                    ? AppConstants.darkTextPrimary
                    : AppConstants.textPrimary,
              ),
            ),
            Text(
              title,
              style: theme.textTheme.bodyMedium?.copyWith(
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

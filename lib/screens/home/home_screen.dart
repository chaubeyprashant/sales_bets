import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/app_constants.dart';
import '../../providers/auth_provider.dart';
import '../../providers/theme_provider.dart';
import '../../models/user_model.dart';
import '../../widgets/event_card.dart';
import '../../widgets/team_card.dart';
import '../../widgets/stream_card.dart';
import '../../widgets/credit_display.dart';
import '../../widgets/achievement_badge.dart';
import '../teams/teams_screen.dart' as teams;
import '../streams/streams_screen.dart' as streams;
import '../profile/profile_screen.dart' as profile;

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          const _HomeTab(),
          teams.TeamsScreen(),
          streams.StreamsScreen(),
          profile.ProfileScreen(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        selectedItemColor: AppConstants.primaryColor,
        unselectedItemColor:
            isDark ? AppConstants.darkTextTertiary : AppConstants.textTertiary,
        backgroundColor:
            isDark ? AppConstants.darkSurface : AppConstants.lightSurface,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.groups_outlined),
            activeIcon: Icon(Icons.groups),
            label: 'Teams',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.live_tv_outlined),
            activeIcon: Icon(Icons.live_tv),
            label: 'Streams',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outlined),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class _HomeTab extends ConsumerWidget {
  const _HomeTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final user = ref.watch(currentUserProvider);

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Welcome back,',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: isDark
                    ? AppConstants.darkTextSecondary
                    : AppConstants.textSecondary,
              ),
            ),
            Text(
              user?.displayName ?? 'Guest',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: isDark
                    ? AppConstants.darkTextPrimary
                    : AppConstants.textPrimary,
              ),
            ),
          ],
        ),
        actions: [
          // Credits display
          if (user != null)
            Padding(
              padding: const EdgeInsets.only(right: AppConstants.spacingM),
              child: CreditDisplay(credits: user.credits),
            ),
          // Theme toggle
          IconButton(
            icon: Icon(
              isDark ? Icons.light_mode : Icons.dark_mode,
            ),
            onPressed: () {
              ref.read(themeModeProvider.notifier).toggleTheme();
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstants.spacingM),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Quick stats
            _buildQuickStats(user),

            const SizedBox(height: AppConstants.spacingL),

            // Live events section
            _buildSectionHeader(
              context,
              'Live Events',
              onSeeAll: () {
                // TODO: Navigate to events screen
              },
            ),
            const SizedBox(height: AppConstants.spacingM),
            _buildLiveEventsList(),

            const SizedBox(height: AppConstants.spacingL),

            // Trending teams section
            _buildSectionHeader(
              context,
              'Trending Teams',
              onSeeAll: () {
                // TODO: Navigate to teams screen
              },
            ),
            const SizedBox(height: AppConstants.spacingM),
            _buildTrendingTeamsList(),

            const SizedBox(height: AppConstants.spacingL),

            // Live streams section
            _buildSectionHeader(
              context,
              'Live Streams',
              onSeeAll: () {
                // TODO: Navigate to streams screen
              },
            ),
            const SizedBox(height: AppConstants.spacingM),
            _buildLiveStreamsList(),

            const SizedBox(height: AppConstants.spacingL),

            // Recent achievements
            if (user?.achievements.isNotEmpty == true)
              _buildRecentAchievements(context, user!.achievements),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickStats(UserModel? user) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.spacingL),
        child: Row(
          children: [
            Expanded(
              child: _buildStatItem(
                'Credits',
                user?.credits.toString() ?? '0',
                Icons.account_balance_wallet,
                AppConstants.primaryColor,
              ),
            ),
            Container(
              width: 1,
              height: 40,
              color: Colors.grey.withOpacity(0.3),
            ),
            Expanded(
              child: _buildStatItem(
                'Winnings',
                user?.totalWinnings.toString() ?? '0',
                Icons.trending_up,
                AppConstants.successColor,
              ),
            ),
            Container(
              width: 1,
              height: 40,
              color: Colors.grey.withOpacity(0.3),
            ),
            Expanded(
              child: _buildStatItem(
                'Teams',
                user?.followingTeams.length.toString() ?? '0',
                Icons.groups,
                AppConstants.accentColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(
      String label, String value, IconData icon, Color color) {
    return Column(
      children: [
        Icon(icon, color: color, size: 24),
        const SizedBox(height: AppConstants.spacingS),
        Text(
          value,
          style: const TextStyle(
            fontSize: AppConstants.fontSizeXL,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            fontSize: AppConstants.fontSizeS,
            color: AppConstants.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildSectionHeader(
    BuildContext context,
    String title, {
    VoidCallback? onSeeAll,
  }) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: isDark
                ? AppConstants.darkTextPrimary
                : AppConstants.textPrimary,
          ),
        ),
        if (onSeeAll != null)
          TextButton(
            onPressed: onSeeAll,
            child: const Text('See All'),
          ),
      ],
    );
  }

  Widget _buildLiveEventsList() {
    // Mock data - in real app, this would come from a provider
    final events = [
      {
        'id': '1',
        'title': 'Q4 Sales Challenge',
        'description': 'Teams compete for the highest Q4 sales numbers',
        'prizePool': 5000,
        'participants': 12,
        'timeLeft': '2h 30m',
        'imageUrl': null,
      },
      {
        'id': '2',
        'title': 'Customer Acquisition Race',
        'description': 'First team to reach 1000 new customers wins',
        'prizePool': 3000,
        'participants': 8,
        'timeLeft': '5h 15m',
        'imageUrl': null,
      },
    ];

    return SizedBox(
      height: 200,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: events.length,
        itemBuilder: (context, index) {
          final event = events[index];
          return SizedBox(
            width: 280,
            child: EventCard(
              eventId: event['id'] as String,
              title: event['title'] as String,
              description: event['description'] as String,
              prizePool: event['prizePool'] as int,
              participants: event['participants'] as int,
              timeLeft: event['timeLeft'] as String,
              imageUrl: event['imageUrl'] as String?,
            ),
          );
        },
      ),
    );
  }

  Widget _buildTrendingTeamsList() {
    // Mock data
    final teams = [
      {
        'id': '1',
        'name': 'Sales Titans',
        'winRate': 85.5,
        'followers': 1250,
        'isLive': true,
        'logoUrl': null,
      },
      {
        'id': '2',
        'name': 'Revenue Raiders',
        'winRate': 78.2,
        'followers': 980,
        'isLive': false,
        'logoUrl': null,
      },
    ];

    return SizedBox(
      height: 120,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: teams.length,
        itemBuilder: (context, index) {
          final team = teams[index];
          return SizedBox(
            width: 200,
            child: TeamCard(
              teamId: team['id'] as String,
              name: team['name'] as String,
              winRate: team['winRate'] as double,
              followers: team['followers'] as int,
              isLive: team['isLive'] as bool,
              logoUrl: team['logoUrl'] as String?,
            ),
          );
        },
      ),
    );
  }

  Widget _buildLiveStreamsList() {
    // Mock data
    final streams = [
      {
        'id': '1',
        'title': 'Sales Titans Live Training',
        'viewers': 245,
        'teamName': 'Sales Titans',
        'thumbnailUrl': null,
      },
      {
        'id': '2',
        'title': 'Revenue Raiders Strategy Session',
        'viewers': 189,
        'teamName': 'Revenue Raiders',
        'thumbnailUrl': null,
      },
    ];

    return SizedBox(
      height: 160,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: streams.length,
        itemBuilder: (context, index) {
          final stream = streams[index];
          return SizedBox(
            width: 240,
            child: StreamCard(
              streamId: stream['id'] as String,
              title: stream['title'] as String,
              viewers: stream['viewers'] as int,
              teamName: stream['teamName'] as String,
              thumbnailUrl: stream['thumbnailUrl'] as String?,
            ),
          );
        },
      ),
    );
  }

  Widget _buildRecentAchievements(
      BuildContext context, List<String> achievements) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Recent Achievements',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: isDark
                ? AppConstants.darkTextPrimary
                : AppConstants.textPrimary,
          ),
        ),
        const SizedBox(height: AppConstants.spacingM),
        SizedBox(
          height: 80,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: achievements.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(right: AppConstants.spacingM),
                child: AchievementBadge(
                  achievementId: achievements[index],
                  size: 60,
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

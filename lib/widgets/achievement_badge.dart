import 'package:flutter/material.dart';
import '../constants/app_constants.dart';

class AchievementBadge extends StatelessWidget {
  final String achievementId;
  final double size;
  final bool showTooltip;

  const AchievementBadge({
    super.key,
    required this.achievementId,
    this.size = 50,
    this.showTooltip = true,
  });

  @override
  Widget build(BuildContext context) {
    final achievement = _getAchievementData(achievementId);

    return Tooltip(
      message: showTooltip ? achievement['name'] : '',
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: achievement['colors'],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: achievement['colors'][0].withOpacity(0.3),
              blurRadius: 8,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Icon(
          achievement['icon'],
          color: Colors.white,
          size: size * 0.5,
        ),
      ),
    );
  }

  Map<String, dynamic> _getAchievementData(String achievementId) {
    switch (achievementId) {
      case 'first_bet':
        return {
          'name': 'First Bet',
          'icon': Icons.casino,
          'colors': [AppConstants.primaryColor, AppConstants.secondaryColor],
        };
      case 'first_win':
        return {
          'name': 'First Win',
          'icon': Icons.emoji_events,
          'colors': [AppConstants.successColor, AppConstants.warningColor],
        };
      case 'big_winner':
        return {
          'name': 'Big Winner',
          'icon': Icons.trending_up,
          'colors': [AppConstants.warningColor, AppConstants.errorColor],
        };
      case 'team_follower':
        return {
          'name': 'Team Follower',
          'icon': Icons.groups,
          'colors': [AppConstants.accentColor, AppConstants.primaryColor],
        };
      case 'stream_watcher':
        return {
          'name': 'Stream Watcher',
          'icon': Icons.live_tv,
          'colors': [AppConstants.errorColor, AppConstants.secondaryColor],
        };
      case 'lucky_streak':
        return {
          'name': 'Lucky Streak',
          'icon': Icons.local_fire_department,
          'colors': [AppConstants.errorColor, AppConstants.warningColor],
        };
      case 'high_roller':
        return {
          'name': 'High Roller',
          'icon': Icons.diamond,
          'colors': [AppConstants.secondaryColor, AppConstants.accentColor],
        };
      case 'social_butterfly':
        return {
          'name': 'Social Butterfly',
          'icon': Icons.chat,
          'colors': [AppConstants.accentColor, AppConstants.successColor],
        };
      default:
        return {
          'name': 'Achievement',
          'icon': Icons.star,
          'colors': [AppConstants.primaryColor, AppConstants.secondaryColor],
        };
    }
  }
}

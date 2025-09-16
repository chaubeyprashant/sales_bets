import 'package:flutter/material.dart';

class AppConstants {
  // App Information
  static const String appName = 'Sales Bets';
  static const String appVersion = '1.0.0';

  // Colors
  static const Color primaryColor = Color(0xFF6366F1);
  static const Color secondaryColor = Color(0xFF8B5CF6);
  static const Color accentColor = Color(0xFF06B6D4);
  static const Color successColor = Color(0xFF10B981);
  static const Color warningColor = Color(0xFFF59E0B);
  static const Color errorColor = Color(0xFFEF4444);

  // Dark Theme Colors
  static const Color darkBackground = Color(0xFF0F0F23);
  static const Color darkSurface = Color(0xFF1A1A2E);
  static const Color darkCard = Color(0xFF16213E);

  // Light Theme Colors
  static const Color lightBackground = Color(0xFFF8FAFC);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightCard = Color(0xFFF1F5F9);

  // Text Colors
  static const Color textPrimary = Color(0xFF1E293B);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color textTertiary = Color(0xFF94A3B8);

  // Dark Text Colors
  static const Color darkTextPrimary = Color(0xFFF1F5F9);
  static const Color darkTextSecondary = Color(0xFFCBD5E1);
  static const Color darkTextTertiary = Color(0xFF94A3B8);

  // Spacing
  static const double spacingXS = 4.0;
  static const double spacingS = 8.0;
  static const double spacingM = 16.0;
  static const double spacingL = 24.0;
  static const double spacingXL = 32.0;
  static const double spacingXXL = 48.0;

  // Border Radius
  static const double radiusS = 8.0;
  static const double radiusM = 12.0;
  static const double radiusL = 16.0;
  static const double radiusXL = 24.0;

  // Font Sizes
  static const double fontSizeXS = 12.0;
  static const double fontSizeS = 14.0;
  static const double fontSizeM = 16.0;
  static const double fontSizeL = 18.0;
  static const double fontSizeXL = 20.0;
  static const double fontSizeXXL = 24.0;
  static const double fontSizeXXXL = 32.0;

  // Animation Durations
  static const Duration animationFast = Duration(milliseconds: 200);
  static const Duration animationNormal = Duration(milliseconds: 300);
  static const Duration animationSlow = Duration(milliseconds: 500);

  // Betting Constants
  static const int minBetAmount = 10;
  static const int maxBetAmount = 1000;
  static const int startingCredits = 1000;
  static const double maxOdds = 10.0;
  static const double minOdds = 1.1;

  // Firebase Collections
  static const String usersCollection = 'users';
  static const String teamsCollection = 'teams';
  static const String eventsCollection = 'events';
  static const String betsCollection = 'bets';
  static const String streamsCollection = 'streams';
  static const String chatCollection = 'chat';
  static const String achievementsCollection = 'achievements';

  // Storage Paths
  static const String profileImagesPath = 'profile_images';
  static const String teamLogosPath = 'team_logos';
  static const String eventImagesPath = 'event_images';
  static const String streamThumbnailsPath = 'stream_thumbnails';

  // Achievement Types
  static const List<String> achievementTypes = [
    'first_bet',
    'first_win',
    'big_winner',
    'team_follower',
    'stream_watcher',
    'lucky_streak',
    'high_roller',
    'social_butterfly',
  ];

  // Stream Settings
  static const int maxChatMessages = 100;
  static const Duration chatMessageTimeout = Duration(seconds: 30);
  static const int maxViewersForNotification = 1000;

  // UI Constants
  static const double maxContentWidth = 1200.0;
  static const double mobileBreakpoint = 768.0;
  static const double tabletBreakpoint = 1024.0;

  // Error Messages
  static const String networkError =
      'Network connection error. Please check your internet connection.';
  static const String authError = 'Authentication failed. Please try again.';
  static const String betError = 'Unable to place bet. Please try again.';
  static const String streamError = 'Unable to load stream. Please try again.';
  static const String genericError = 'Something went wrong. Please try again.';

  // Success Messages
  static const String betPlacedSuccess = 'Bet placed successfully!';
  static const String teamFollowedSuccess = 'You are now following this team!';
  static const String profileUpdatedSuccess = 'Profile updated successfully!';
  static const String creditsAddedSuccess = 'Credits added to your account!';
}

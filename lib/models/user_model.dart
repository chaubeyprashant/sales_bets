import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String id;
  final String email;
  final String displayName;
  final String? photoUrl;
  final int credits;
  final int totalWinnings;
  final List<String> followingTeams;
  final List<String> achievements;
  final DateTime createdAt;
  final DateTime lastActive;
  final bool isDarkMode;
  final Map<String, dynamic> preferences;

  UserModel({
    required this.id,
    required this.email,
    required this.displayName,
    this.photoUrl,
    this.credits = 1000, // Starting credits
    this.totalWinnings = 0,
    this.followingTeams = const [],
    this.achievements = const [],
    required this.createdAt,
    required this.lastActive,
    this.isDarkMode = false,
    this.preferences = const {},
  });

  factory UserModel.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return UserModel(
      id: doc.id,
      email: data['email'] ?? '',
      displayName: data['displayName'] ?? '',
      photoUrl: data['photoUrl'],
      credits: data['credits'] ?? 1000,
      totalWinnings: data['totalWinnings'] ?? 0,
      followingTeams: List<String>.from(data['followingTeams'] ?? []),
      achievements: List<String>.from(data['achievements'] ?? []),
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      lastActive: (data['lastActive'] as Timestamp).toDate(),
      isDarkMode: data['isDarkMode'] ?? false,
      preferences: Map<String, dynamic>.from(data['preferences'] ?? {}),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'email': email,
      'displayName': displayName,
      'photoUrl': photoUrl,
      'credits': credits,
      'totalWinnings': totalWinnings,
      'followingTeams': followingTeams,
      'achievements': achievements,
      'createdAt': Timestamp.fromDate(createdAt),
      'lastActive': Timestamp.fromDate(lastActive),
      'isDarkMode': isDarkMode,
      'preferences': preferences,
    };
  }

  UserModel copyWith({
    String? id,
    String? email,
    String? displayName,
    String? photoUrl,
    int? credits,
    int? totalWinnings,
    List<String>? followingTeams,
    List<String>? achievements,
    DateTime? createdAt,
    DateTime? lastActive,
    bool? isDarkMode,
    Map<String, dynamic>? preferences,
  }) {
    return UserModel(
      id: id ?? this.id,
      email: email ?? this.email,
      displayName: displayName ?? this.displayName,
      photoUrl: photoUrl ?? this.photoUrl,
      credits: credits ?? this.credits,
      totalWinnings: totalWinnings ?? this.totalWinnings,
      followingTeams: followingTeams ?? this.followingTeams,
      achievements: achievements ?? this.achievements,
      createdAt: createdAt ?? this.createdAt,
      lastActive: lastActive ?? this.lastActive,
      isDarkMode: isDarkMode ?? this.isDarkMode,
      preferences: preferences ?? this.preferences,
    );
  }
}

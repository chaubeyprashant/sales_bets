import 'package:cloud_firestore/cloud_firestore.dart';

class TeamModel {
  final String id;
  final String name;
  final String description;
  final String? logoUrl;
  final String? coverImageUrl;
  final List<String> members;
  final int followersCount;
  final int totalEarnings;
  final double winRate;
  final List<String> achievements;
  final bool isLive;
  final String? currentStreamId;
  final DateTime createdAt;
  final DateTime lastActive;
  final Map<String, dynamic> stats;

  TeamModel({
    required this.id,
    required this.name,
    required this.description,
    this.logoUrl,
    this.coverImageUrl,
    this.members = const [],
    this.followersCount = 0,
    this.totalEarnings = 0,
    this.winRate = 0.0,
    this.achievements = const [],
    this.isLive = false,
    this.currentStreamId,
    required this.createdAt,
    required this.lastActive,
    this.stats = const {},
  });

  factory TeamModel.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return TeamModel(
      id: doc.id,
      name: data['name'] ?? '',
      description: data['description'] ?? '',
      logoUrl: data['logoUrl'],
      coverImageUrl: data['coverImageUrl'],
      members: List<String>.from(data['members'] ?? []),
      followersCount: data['followersCount'] ?? 0,
      totalEarnings: data['totalEarnings'] ?? 0,
      winRate: (data['winRate'] ?? 0.0).toDouble(),
      achievements: List<String>.from(data['achievements'] ?? []),
      isLive: data['isLive'] ?? false,
      currentStreamId: data['currentStreamId'],
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      lastActive: (data['lastActive'] as Timestamp).toDate(),
      stats: Map<String, dynamic>.from(data['stats'] ?? {}),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'description': description,
      'logoUrl': logoUrl,
      'coverImageUrl': coverImageUrl,
      'members': members,
      'followersCount': followersCount,
      'totalEarnings': totalEarnings,
      'winRate': winRate,
      'achievements': achievements,
      'isLive': isLive,
      'currentStreamId': currentStreamId,
      'createdAt': Timestamp.fromDate(createdAt),
      'lastActive': Timestamp.fromDate(lastActive),
      'stats': stats,
    };
  }

  TeamModel copyWith({
    String? id,
    String? name,
    String? description,
    String? logoUrl,
    String? coverImageUrl,
    List<String>? members,
    int? followersCount,
    int? totalEarnings,
    double? winRate,
    List<String>? achievements,
    bool? isLive,
    String? currentStreamId,
    DateTime? createdAt,
    DateTime? lastActive,
    Map<String, dynamic>? stats,
  }) {
    return TeamModel(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      logoUrl: logoUrl ?? this.logoUrl,
      coverImageUrl: coverImageUrl ?? this.coverImageUrl,
      members: members ?? this.members,
      followersCount: followersCount ?? this.followersCount,
      totalEarnings: totalEarnings ?? this.totalEarnings,
      winRate: winRate ?? this.winRate,
      achievements: achievements ?? this.achievements,
      isLive: isLive ?? this.isLive,
      currentStreamId: currentStreamId ?? this.currentStreamId,
      createdAt: createdAt ?? this.createdAt,
      lastActive: lastActive ?? this.lastActive,
      stats: stats ?? this.stats,
    );
  }
}

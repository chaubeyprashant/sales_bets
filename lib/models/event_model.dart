import 'package:cloud_firestore/cloud_firestore.dart';

enum EventStatus { upcoming, live, completed, cancelled }

class EventModel {
  final String id;
  final String title;
  final String description;
  final String? imageUrl;
  final List<String> participatingTeams;
  final EventStatus status;
  final DateTime startTime;
  final DateTime? endTime;
  final int totalPrizePool;
  final Map<String, int> teamOdds; // teamId -> odds
  final String? streamId;
  final int viewersCount;
  final List<String> tags;
  final Map<String, dynamic> rules;
  final DateTime createdAt;

  EventModel({
    required this.id,
    required this.title,
    required this.description,
    this.imageUrl,
    this.participatingTeams = const [],
    this.status = EventStatus.upcoming,
    required this.startTime,
    this.endTime,
    this.totalPrizePool = 0,
    this.teamOdds = const {},
    this.streamId,
    this.viewersCount = 0,
    this.tags = const [],
    this.rules = const {},
    required this.createdAt,
  });

  factory EventModel.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return EventModel(
      id: doc.id,
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      imageUrl: data['imageUrl'],
      participatingTeams: List<String>.from(data['participatingTeams'] ?? []),
      status: EventStatus.values.firstWhere(
        (e) => e.name == data['status'],
        orElse: () => EventStatus.upcoming,
      ),
      startTime: (data['startTime'] as Timestamp).toDate(),
      endTime: data['endTime'] != null
          ? (data['endTime'] as Timestamp).toDate()
          : null,
      totalPrizePool: data['totalPrizePool'] ?? 0,
      teamOdds: Map<String, int>.from(data['teamOdds'] ?? {}),
      streamId: data['streamId'],
      viewersCount: data['viewersCount'] ?? 0,
      tags: List<String>.from(data['tags'] ?? []),
      rules: Map<String, dynamic>.from(data['rules'] ?? {}),
      createdAt: (data['createdAt'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'title': title,
      'description': description,
      'imageUrl': imageUrl,
      'participatingTeams': participatingTeams,
      'status': status.name,
      'startTime': Timestamp.fromDate(startTime),
      'endTime': endTime != null ? Timestamp.fromDate(endTime!) : null,
      'totalPrizePool': totalPrizePool,
      'teamOdds': teamOdds,
      'streamId': streamId,
      'viewersCount': viewersCount,
      'tags': tags,
      'rules': rules,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  EventModel copyWith({
    String? id,
    String? title,
    String? description,
    String? imageUrl,
    List<String>? participatingTeams,
    EventStatus? status,
    DateTime? startTime,
    DateTime? endTime,
    int? totalPrizePool,
    Map<String, int>? teamOdds,
    String? streamId,
    int? viewersCount,
    List<String>? tags,
    Map<String, dynamic>? rules,
    DateTime? createdAt,
  }) {
    return EventModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      participatingTeams: participatingTeams ?? this.participatingTeams,
      status: status ?? this.status,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      totalPrizePool: totalPrizePool ?? this.totalPrizePool,
      teamOdds: teamOdds ?? this.teamOdds,
      streamId: streamId ?? this.streamId,
      viewersCount: viewersCount ?? this.viewersCount,
      tags: tags ?? this.tags,
      rules: rules ?? this.rules,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  bool get isUpcoming => status == EventStatus.upcoming;
  bool get isLive => status == EventStatus.live;
  bool get isCompleted => status == EventStatus.completed;
  bool get isCancelled => status == EventStatus.cancelled;
}

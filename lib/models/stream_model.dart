import 'package:cloud_firestore/cloud_firestore.dart';

enum StreamStatus { scheduled, live, ended, cancelled }

class StreamModel {
  final String id;
  final String title;
  final String description;
  final String? thumbnailUrl;
  final String streamUrl;
  final String teamId;
  final String? eventId;
  final StreamStatus status;
  final DateTime scheduledTime;
  final DateTime? startTime;
  final DateTime? endTime;
  final int viewersCount;
  final List<String> tags;
  final Map<String, dynamic> settings;

  StreamModel({
    required this.id,
    required this.title,
    required this.description,
    this.thumbnailUrl,
    required this.streamUrl,
    required this.teamId,
    this.eventId,
    this.status = StreamStatus.scheduled,
    required this.scheduledTime,
    this.startTime,
    this.endTime,
    this.viewersCount = 0,
    this.tags = const [],
    this.settings = const {},
  });

  factory StreamModel.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return StreamModel(
      id: doc.id,
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      thumbnailUrl: data['thumbnailUrl'],
      streamUrl: data['streamUrl'] ?? '',
      teamId: data['teamId'] ?? '',
      eventId: data['eventId'],
      status: StreamStatus.values.firstWhere(
        (e) => e.name == data['status'],
        orElse: () => StreamStatus.scheduled,
      ),
      scheduledTime: (data['scheduledTime'] as Timestamp).toDate(),
      startTime: data['startTime'] != null
          ? (data['startTime'] as Timestamp).toDate()
          : null,
      endTime: data['endTime'] != null
          ? (data['endTime'] as Timestamp).toDate()
          : null,
      viewersCount: data['viewersCount'] ?? 0,
      tags: List<String>.from(data['tags'] ?? []),
      settings: Map<String, dynamic>.from(data['settings'] ?? {}),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'title': title,
      'description': description,
      'thumbnailUrl': thumbnailUrl,
      'streamUrl': streamUrl,
      'teamId': teamId,
      'eventId': eventId,
      'status': status.name,
      'scheduledTime': Timestamp.fromDate(scheduledTime),
      'startTime': startTime != null ? Timestamp.fromDate(startTime!) : null,
      'endTime': endTime != null ? Timestamp.fromDate(endTime!) : null,
      'viewersCount': viewersCount,
      'tags': tags,
      'settings': settings,
    };
  }

  StreamModel copyWith({
    String? id,
    String? title,
    String? description,
    String? thumbnailUrl,
    String? streamUrl,
    String? teamId,
    String? eventId,
    StreamStatus? status,
    DateTime? scheduledTime,
    DateTime? startTime,
    DateTime? endTime,
    int? viewersCount,
    List<String>? tags,
    Map<String, dynamic>? settings,
  }) {
    return StreamModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      streamUrl: streamUrl ?? this.streamUrl,
      teamId: teamId ?? this.teamId,
      eventId: eventId ?? this.eventId,
      status: status ?? this.status,
      scheduledTime: scheduledTime ?? this.scheduledTime,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      viewersCount: viewersCount ?? this.viewersCount,
      tags: tags ?? this.tags,
      settings: settings ?? this.settings,
    );
  }

  bool get isScheduled => status == StreamStatus.scheduled;
  bool get isLive => status == StreamStatus.live;
  bool get isEnded => status == StreamStatus.ended;
  bool get isCancelled => status == StreamStatus.cancelled;
}

class ChatMessage {
  final String id;
  final String userId;
  final String userName;
  final String? userAvatar;
  final String message;
  final DateTime timestamp;
  final String streamId;
  final bool isSystemMessage;

  ChatMessage({
    required this.id,
    required this.userId,
    required this.userName,
    this.userAvatar,
    required this.message,
    required this.timestamp,
    required this.streamId,
    this.isSystemMessage = false,
  });

  factory ChatMessage.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return ChatMessage(
      id: doc.id,
      userId: data['userId'] ?? '',
      userName: data['userName'] ?? '',
      userAvatar: data['userAvatar'],
      message: data['message'] ?? '',
      timestamp: (data['timestamp'] as Timestamp).toDate(),
      streamId: data['streamId'] ?? '',
      isSystemMessage: data['isSystemMessage'] ?? false,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'userId': userId,
      'userName': userName,
      'userAvatar': userAvatar,
      'message': message,
      'timestamp': Timestamp.fromDate(timestamp),
      'streamId': streamId,
      'isSystemMessage': isSystemMessage,
    };
  }
}

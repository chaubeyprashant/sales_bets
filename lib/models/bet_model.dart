import 'package:cloud_firestore/cloud_firestore.dart';

enum BetStatus { pending, won, lost, cancelled }

class BetModel {
  final String id;
  final String userId;
  final String eventId;
  final String teamId;
  final int stakeAmount;
  final int potentialWinnings;
  final int odds;
  final BetStatus status;
  final DateTime placedAt;
  final DateTime? resolvedAt;
  final String? notes;

  BetModel({
    required this.id,
    required this.userId,
    required this.eventId,
    required this.teamId,
    required this.stakeAmount,
    required this.potentialWinnings,
    required this.odds,
    this.status = BetStatus.pending,
    required this.placedAt,
    this.resolvedAt,
    this.notes,
  });

  factory BetModel.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return BetModel(
      id: doc.id,
      userId: data['userId'] ?? '',
      eventId: data['eventId'] ?? '',
      teamId: data['teamId'] ?? '',
      stakeAmount: data['stakeAmount'] ?? 0,
      potentialWinnings: data['potentialWinnings'] ?? 0,
      odds: data['odds'] ?? 1,
      status: BetStatus.values.firstWhere(
        (e) => e.name == data['status'],
        orElse: () => BetStatus.pending,
      ),
      placedAt: (data['placedAt'] as Timestamp).toDate(),
      resolvedAt: data['resolvedAt'] != null
          ? (data['resolvedAt'] as Timestamp).toDate()
          : null,
      notes: data['notes'],
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'userId': userId,
      'eventId': eventId,
      'teamId': teamId,
      'stakeAmount': stakeAmount,
      'potentialWinnings': potentialWinnings,
      'odds': odds,
      'status': status.name,
      'placedAt': Timestamp.fromDate(placedAt),
      'resolvedAt': resolvedAt != null ? Timestamp.fromDate(resolvedAt!) : null,
      'notes': notes,
    };
  }

  BetModel copyWith({
    String? id,
    String? userId,
    String? eventId,
    String? teamId,
    int? stakeAmount,
    int? potentialWinnings,
    int? odds,
    BetStatus? status,
    DateTime? placedAt,
    DateTime? resolvedAt,
    String? notes,
  }) {
    return BetModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      eventId: eventId ?? this.eventId,
      teamId: teamId ?? this.teamId,
      stakeAmount: stakeAmount ?? this.stakeAmount,
      potentialWinnings: potentialWinnings ?? this.potentialWinnings,
      odds: odds ?? this.odds,
      status: status ?? this.status,
      placedAt: placedAt ?? this.placedAt,
      resolvedAt: resolvedAt ?? this.resolvedAt,
      notes: notes ?? this.notes,
    );
  }

  bool get isPending => status == BetStatus.pending;
  bool get isWon => status == BetStatus.won;
  bool get isLost => status == BetStatus.lost;
  bool get isCancelled => status == BetStatus.cancelled;

  // In the no-loss system, users can only win or have their bet cancelled
  // They never lose their stake amount
  int get actualWinnings {
    switch (status) {
      case BetStatus.won:
        return potentialWinnings;
      case BetStatus.lost:
      case BetStatus.cancelled:
        return 0; // No loss, stake is returned
      case BetStatus.pending:
        return 0;
    }
  }
}

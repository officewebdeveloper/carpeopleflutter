import 'package:equatable/equatable.dart';

import '../../../profile/domain/entities/user_rate.dart';

class Rate extends Equatable {
  const Rate({
    required this.comment,
    required this.score,
    required this.user,
    required this.created,
    required this.updated,
  });

  final String? comment;
  final num? score;
  final ScorerUser? user;
  final DateTime? created;
  final DateTime? updated;

  Rate copyWith({
    String? comment,
    num? score,
    ScorerUser? user,
    DateTime? created,
    DateTime? updated,
  }) =>
      Rate(
        comment: comment ?? this.comment,
        score: score ?? this.score,
        user: user ?? this.user,
        created: created ?? this.created,
        updated: updated ?? this.updated,
      );

  @override
  List<Object?> get props => [
        comment,
        score,
        user,
      ];
}

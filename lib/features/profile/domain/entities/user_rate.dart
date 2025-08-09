
class UserRate {
  UserRate({
    required this.id,
    required this.created,
    required this.updated,
    required this.score,
    required this.scorerUser,
  });

  final dynamic id;
  final dynamic created;
  final dynamic updated;
  final num? score;
  final ScorerUser? scorerUser;

  UserRate copyWith({
    dynamic id,
    dynamic created,
    dynamic updated,
    num? score,
    ScorerUser? scorerUser,
  }) =>
      UserRate(
        id: id ?? this.id,
        created: created ?? this.created,
        updated: updated ?? this.updated,
        score: score ?? this.score,
        scorerUser: scorerUser ?? this.scorerUser,
      );
}

class ScorerUser {
  ScorerUser({
    required this.id,
    required this.created,
    required this.updated,
    required this.phoneNumber,
    required this.email,
    required this.fullName,
    required this.bio,
    required this.profileImageAddress,
    required this.accountBalance,
    required this.accountBalanceFormatted,
    required this.roundedScore,
    required this.status,
    required this.userScores,
  });

  final String? id;
  final DateTime? created;
  final DateTime? updated;
  final String? phoneNumber;
  final dynamic email;
  final String? fullName;
  final dynamic bio;
  final String? profileImageAddress;
  final num? accountBalance;
  final String? accountBalanceFormatted;
  final num? roundedScore;
  final num? status;
  final List<dynamic>? userScores;

  ScorerUser copyWith({
    String? id,
    DateTime? created,
    DateTime? updated,
    String? phoneNumber,
    dynamic email,
    String? fullName,
    dynamic bio,
    String? profileImageAddress,
    num? accountBalance,
    String? accountBalanceFormatted,
    num? roundedScore,
    num? status,
    List<dynamic>? userScores,
  }) =>
      ScorerUser(
        id: id ?? this.id,
        created: created ?? this.created,
        updated: updated ?? this.updated,
        phoneNumber: phoneNumber ?? this.phoneNumber,
        email: email ?? this.email,
        fullName: fullName ?? this.fullName,
        bio: bio ?? this.bio,
        profileImageAddress: profileImageAddress ?? this.profileImageAddress,
        accountBalance: accountBalance ?? this.accountBalance,
        accountBalanceFormatted:
            accountBalanceFormatted ?? this.accountBalanceFormatted,
        roundedScore: roundedScore ?? this.roundedScore,
        status: status ?? this.status,
        userScores: userScores ?? this.userScores,
      );
}

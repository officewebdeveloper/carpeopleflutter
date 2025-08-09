import 'package:equatable/equatable.dart';
import 'package:flutter/painting.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../../../../core/colors/app_colors.dart';

import '../../../profile/domain/entities/user.dart';
import 'credit_card.dart';

class Withdraw extends Equatable {
  const Withdraw({
    required this.amount,
    required this.created,
    required this.creditCard,
    required this.id,
    required this.status,
    required this.statusTitle,
    required this.updated,
    required this.user,
  });

  final int? amount;
  final DateTime? created;
  final CreditCard? creditCard;
  final String? id;
  final int? status;
  final String? statusTitle;
  final DateTime? updated;
  final User? user;

  Withdraw copyWith({
    int? amount,
    DateTime? created,
    CreditCard? creditCard,
    String? id,
    int? status,
    String? statusTitle,
    DateTime? updated,
    User? user,
  }) =>
      Withdraw(
        amount: amount ?? this.amount,
        created: created ?? this.created,
        creditCard: creditCard ?? this.creditCard,
        id: id ?? this.id,
        status: status ?? this.status,
        statusTitle: statusTitle ?? this.statusTitle,
        updated: updated ?? this.updated,
        user: user ?? this.user,
      );

  @override
  List<Object?> get props => [
        amount,
        created,
        creditCard,
        id,
        status,
        statusTitle,
        updated,
        user,
      ];
}

enum WithdrawStatus {
  newWithdraw,
  active,
  done,
  cancelled,
}

extension WithdrawRequestStatus on Withdraw {
  WithdrawStatus get withdrawStatus => status!.toInt().getWithdrawStatus();
}

extension WithdrawStatusParsing on int {
  WithdrawStatus getWithdrawStatus() => _intToWithdrawStatus(this);
}

WithdrawStatus _intToWithdrawStatus(int index) {
  return WithdrawStatus.values.singleWhere((status) => status.index == index);
}

extension WithdrawStatusString on WithdrawStatus {
  String displayTitle(AppLocalizations locale) {
    switch (this) {
      case WithdrawStatus.newWithdraw:
        return locale.pending;
      case WithdrawStatus.active:
        return locale.pending;
      case WithdrawStatus.cancelled:
        return locale.cancelled;
      case WithdrawStatus.done:
        return locale.payed;
      default:
        return "N/A";
    }
  }

  Color get getColor {
    switch (this) {
      case WithdrawStatus.newWithdraw:
        return AppColors.textSubtitleColor;
      case WithdrawStatus.active:
        return AppColors.textSubtitleColor;
      case WithdrawStatus.cancelled:
        return AppColors.colorRed;
      case WithdrawStatus.done:
        return AppColors.greenColor;
      default:
        return AppColors.textSubtitleColor;
    }
  }
}

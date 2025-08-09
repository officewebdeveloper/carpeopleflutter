import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class PriceModel {
  final PriceType priceType;
  final int payFrom;
  final int payTo;
  final int earnFrom;
  final int earnTo;

  PriceModel({
    required this.priceType,
    required this.payFrom,
    required this.payTo,
    required this.earnFrom,
    required this.earnTo,
  });

  PriceModel copyWith({
    PriceType? priceType,
    int? payFrom,
    int? payTo,
    int? earnFrom,
    int? earnTo,
  }) =>
      PriceModel(
        priceType: priceType ?? this.priceType,
        payFrom: payFrom ?? this.payFrom,
        payTo: payTo ?? this.payTo,
        earnFrom: earnFrom ?? this.earnFrom,
        earnTo: earnTo ?? this.earnTo,
      );
}

enum PriceType {
  all,
  free,
  earn,
  pay,
}

extension PriceTypeExtension on String {
  PriceType strToPriceType(AppLocalizations locale) {
    if (this == locale.all) {
      return PriceType.all;
    } else if (this == locale.free) {
      return PriceType.free;
    } else if (this == locale.earn) {
      return PriceType.earn;
    } else if (this == locale.pay) {
      return PriceType.pay;
    } else {
      return PriceType.all;
    }
  }
}

extension PriceTypeToStringExtension on PriceType {
  String priceTypeToStr(AppLocalizations? locale) {
    switch (this) {
      case PriceType.all:
        return locale!.all;
      case PriceType.free:
        return locale!.free;
      case PriceType.earn:
        return locale!.earn;
      case PriceType.pay:
        return locale!.pay;
      default:
        return locale!.all;
    }
  }
}

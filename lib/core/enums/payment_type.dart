enum PaymentType {
  swap,
  commission,
  extendTime,
  wallet,
}

extension PaymentExt on PaymentType {
  String get title {
    switch (this) {
      case PaymentType.swap:
        return "swap";
      case PaymentType.commission:
        return "commission";
      case PaymentType.extendTime:
        return "extendTime";
      case PaymentType.wallet:
        return "wallet";
      default:
        return "N/A";
    }
  }
}

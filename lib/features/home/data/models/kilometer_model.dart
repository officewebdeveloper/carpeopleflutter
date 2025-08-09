class KilometerModel {
  final int min;
  final int max;

  KilometerModel({
    required this.min,
    required this.max,
  });

  KilometerModel copyWith({
    int? min,
    int? max,
  }) =>
      KilometerModel(
        min: min ?? this.min,
        max: max ?? this.max,
      );
}

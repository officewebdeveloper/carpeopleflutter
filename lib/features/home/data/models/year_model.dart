class YearModel {
  final int min;
  final int max;

  YearModel({
    required this.min,
    required this.max,
  });

  YearModel copyWith({
    int? min,
    int? max,
  }) =>
      YearModel(
        min: min ?? this.min,
        max: max ?? this.max,
      );
}

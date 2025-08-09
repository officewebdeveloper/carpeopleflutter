class CarDetailError {
  final bool brand;
  final bool model;
  final bool type;
  final bool interiorColor;
  final bool color;
  final bool year;
  final bool mileage;
  final bool fuel;
  final bool cylinders;
  final bool seats;

  CarDetailError({
    this.brand = false,
    this.model = false,
    this.type = false,
    this.interiorColor = false,
    this.color = false,
    this.year = false,
    this.mileage = false,
    this.fuel = false,
    this.cylinders = false,
    this.seats = false,
  });

  CarDetailError copyWith({
    bool? brand,
    bool? model,
    bool? type,
    bool? interiorColor,
    bool? color,
    bool? year,
    bool? mileage,
    bool? fuel,
    bool? cylinders,
    bool? seats,
  }) =>
      CarDetailError(
        brand: brand ?? this.brand,
        model: model ?? this.model,
        type: type ?? this.type,
        interiorColor: interiorColor ?? this.interiorColor,
        color: color ?? this.color,
        year: year ?? this.year,
        mileage: mileage ?? this.mileage,
        fuel: fuel ?? this.fuel,
        cylinders: cylinders ?? this.cylinders,
        seats: seats ?? this.seats,
      );
}

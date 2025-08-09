import 'package:equatable/equatable.dart';

class CarBrand extends Equatable {
  const CarBrand({
    this.id,
    this.created,
    this.updated,
    this.verified,
    this.name,
  });

  final String? id;
  final DateTime? created;
  final DateTime? updated;
  final bool? verified;
  final String? name;

  @override
  List<Object?> get props => [
        id,
        created,
        updated,
        verified,
        name,
      ];
}

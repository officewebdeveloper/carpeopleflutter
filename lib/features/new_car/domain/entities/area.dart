import 'package:equatable/equatable.dart';

class Area extends Equatable {
  const Area({
    this.id,
    this.created,
    this.updated,
    this.content,
  });

  final String? id;
  final DateTime? created;
  final DateTime? updated;
  final String? content;

  @override
  List<Object?> get props => [
        id,
        created,
        updated,
        content,
      ];
}

import 'package:equatable/equatable.dart';

import '../../domain/entities/area.dart';

class AreaList extends Equatable {
  const AreaList({
    required this.content,
  });

  final List<Area>? content;

  AreaList copyWith({
    List<Area>? content,
  }) =>
      AreaList(
        content: content ?? this.content,
      );

  @override
  List<Object?> get props => [
        content,
      ];
}

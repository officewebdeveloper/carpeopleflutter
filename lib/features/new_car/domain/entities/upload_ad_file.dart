import 'package:equatable/equatable.dart';

class UploadAdFile extends Equatable {
  const UploadAdFile({
    required this.id,
    required this.link,
    required this.trackId,
  });

  final String? id;
  final String? link;
  final String? trackId;

  @override
  List<Object?> get props => [
        id,
        link,
        trackId,
      ];
}

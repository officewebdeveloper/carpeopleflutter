import 'package:equatable/equatable.dart';

class StartAd extends Equatable {
  const StartAd({
    this.isNew,
    this.trackId,
  });

  final bool? isNew;
  final String? trackId;

  @override
  List<Object?> get props => [
        isNew,
        trackId,
      ];
}

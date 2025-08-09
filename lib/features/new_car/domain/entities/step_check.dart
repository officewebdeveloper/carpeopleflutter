import 'package:equatable/equatable.dart';

class StepCheck extends Equatable {
  const StepCheck({
    this.lastCompleteStep,
    this.trackId,
  });

  final num? lastCompleteStep;
  final String? trackId;

  @override
  List<Object?> get props => [
        lastCompleteStep,
        trackId,
      ];
}

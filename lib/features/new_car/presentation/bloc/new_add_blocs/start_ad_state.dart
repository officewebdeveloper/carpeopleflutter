part of 'start_ad_bloc.dart';

abstract class StartAdState extends Equatable {
  const StartAdState();

  @override
  List<Object> get props => [];
}

class StartAdInitial extends StartAdState {}

class StartAdLoading extends StartAdState {}

class StartAdLoaded extends StartAdState {
  final StartAd startAd;
  final int source;

  const StartAdLoaded({
    required this.startAd,
    required this.source,
  });

  @override
  List<Object> get props => [
        startAd,
        source,
      ];
}

class StartAdError extends StartAdState {
  final Failure failure;
  final int source;

  const StartAdError({
    required this.failure,
    required this.source,
  });

  @override
  List<Object> get props => [failure, source];
}

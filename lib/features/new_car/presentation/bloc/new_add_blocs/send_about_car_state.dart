part of 'send_about_car_bloc.dart';

abstract class SendAboutCarState extends Equatable {
  const SendAboutCarState();

  @override
  List<Object> get props => [];
}

class SendAboutCarInitial extends SendAboutCarState {}

class SendAboutCarLoading extends SendAboutCarState {}

class SendAboutCarLoaded extends SendAboutCarState {
  final StepCheck stepCheck;
  final List<CarAd>? myAds;

  const SendAboutCarLoaded({
    required this.stepCheck,
    required this.myAds,
  });

  @override
  List<Object> get props => [
        stepCheck,
        myAds ?? [],
      ];
}

class SendAboutCarError extends SendAboutCarState {
  final Failure failure;

  const SendAboutCarError({
    required this.failure,
  });

  @override
  List<Object> get props => [failure];
}

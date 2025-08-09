part of 'send_about_car_bloc.dart';

abstract class SendAboutCarEvent extends Equatable {
  const SendAboutCarEvent();

  @override
  List<Object> get props => [];
}

class PostSendAboutCarEvent extends SendAboutCarEvent {
  final String trackId;
  final String extraDetails;

  const PostSendAboutCarEvent(
    this.trackId,
    this.extraDetails,
  );

  @override
  List<Object> get props => [
        trackId,
        extraDetails,
      ];
}

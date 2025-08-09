part of 'send_car_details_bloc.dart';

abstract class SendCarDetailsEvent extends Equatable {
  const SendCarDetailsEvent();

  @override
  List<Object> get props => [];
}

class PostSendCarDetailsEvent extends SendCarDetailsEvent {
  final String trackId;
  final Map<String, dynamic> data;

  const PostSendCarDetailsEvent(
    this.trackId,
    this.data,
  );

  @override
  List<Object> get props => [
        trackId,
        data,
      ];
}

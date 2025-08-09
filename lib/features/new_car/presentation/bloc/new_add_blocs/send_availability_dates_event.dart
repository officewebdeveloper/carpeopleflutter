part of 'send_availability_dates_bloc.dart';

abstract class SendAvailabilityDatesEvent extends Equatable {
  const SendAvailabilityDatesEvent();

  @override
  List<Object> get props => [];
}

class PostSendAvailabilityDatesEvent extends SendAvailabilityDatesEvent {
  final String trackId;
  final Map<String, dynamic> availabilityDates;

  const PostSendAvailabilityDatesEvent(
    this.trackId,
    this.availabilityDates,
  );

  @override
  List<Object> get props => [
        trackId,
        availabilityDates,
      ];
}

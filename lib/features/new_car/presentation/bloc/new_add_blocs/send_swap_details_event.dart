part of 'send_swap_details_bloc.dart';

abstract class SendSwapDetailsEvent extends Equatable {
  const SendSwapDetailsEvent();

  @override
  List<Object> get props => [];
}

class PostSendSwapDetailsEvent extends SendSwapDetailsEvent {
  final String trackId;
  final Map<String, dynamic> swapDetails;

  const PostSendSwapDetailsEvent(
    this.trackId,
    this.swapDetails,
  );

  @override
  List<Object> get props => [
        trackId,
        swapDetails,
      ];
}

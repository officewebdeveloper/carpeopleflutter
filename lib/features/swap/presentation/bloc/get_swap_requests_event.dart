part of 'get_swap_requests_bloc.dart';

abstract class GetSwapRequestsEvent extends Equatable {
  const GetSwapRequestsEvent();

  @override
  List<Object> get props => [];
}

class GetGetSwapRequestsEvent extends GetSwapRequestsEvent {
  final String userId;

  const GetGetSwapRequestsEvent(
    this.userId,
  );

  @override
  List<Object> get props => [
        userId,
      ];
}

class GetNextSwapRequestsEvent extends GetSwapRequestsEvent {
  final String userId;

  const GetNextSwapRequestsEvent(
    this.userId,
  );

  @override
  List<Object> get props => [
        userId,
      ];
}

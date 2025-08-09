part of 'get_swap_requests_bloc.dart';

abstract class GetSwapRequestsState extends Equatable {
  const GetSwapRequestsState();

  @override
  List<Object> get props => [];
}

class GetSwapRequestsInitial extends GetSwapRequestsState {}

class GetSwapRequestsLoading extends GetSwapRequestsState {}

class GetNextSwapRequestsLoading extends GetSwapRequestsState {}

class GetSwapRequestsLoaded extends GetSwapRequestsState {
  final List<SwapRequest> swapRequests;

  const GetSwapRequestsLoaded({
    required this.swapRequests,
  });

  @override
  List<Object> get props => [swapRequests];
}

class GetSwapRequestsError extends GetSwapRequestsState {
  final Failure failure;

  const GetSwapRequestsError({
    required this.failure,
  });

  @override
  List<Object> get props => [failure];
}

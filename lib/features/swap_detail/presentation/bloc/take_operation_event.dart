part of 'take_operation_bloc.dart';

abstract class TakeOperationEvent extends Equatable {
  const TakeOperationEvent();

  @override
  List<Object?> get props => [];
}

class PostTakeEvent extends TakeOperationEvent {
  final BuildContext context;
  final String? swapId;
  final String? userId;

  const PostTakeEvent(
    this.context,
    this.swapId,
    this.userId,
  );

  @override
  List<Object?> get props => [
        context,
        swapId,
        userId,
      ];
}

class PostTakeBackEvent extends TakeOperationEvent {
  final String? swapId;
  final String? userId;
  final SwapRequest? swap;

  const PostTakeBackEvent(
    this.swapId,
    this.userId,
    this.swap,
  );

  @override
  List<Object?> get props => [
        swapId,
        userId,
        swap,
      ];
}

part of 'swap_operation_bloc.dart';

abstract class SwapOperationEvent extends Equatable {
  const SwapOperationEvent();

  @override
  List<Object?> get props => [];
}

class PostConfirmSwapOperationEvent extends SwapOperationEvent {
  final String? swapId;
  final String? userName;
  final bool isAccepted;

  const PostConfirmSwapOperationEvent(
    this.swapId,
    this.userName,
    this.isAccepted,
  );

  @override
  List<Object?> get props => [
        swapId,
        userName,
        isAccepted,
      ];
}

class DeleteCancelSwapOperationEvent extends SwapOperationEvent {
  final String? swapId;
  final String? username;

  const DeleteCancelSwapOperationEvent(
    this.swapId,
    this.username,
  );

  @override
  List<Object?> get props => [
        swapId,
        username,
      ];
}

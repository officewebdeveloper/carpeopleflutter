part of 'time_operation_bloc.dart';

abstract class TimeOperationEvent extends Equatable {
  const TimeOperationEvent();

  @override
  List<Object?> get props => [];
}

class PostExtendTimeEvent extends TimeOperationEvent {
  final String? userId;
  final Map<String, dynamic> requestData;

  const PostExtendTimeEvent(
    this.userId,
    this.requestData,
  );

  @override
  List<Object?> get props => [
        userId,
        requestData,
      ];
}

class PostConfirmExtendTimeEvent extends TimeOperationEvent {
  final bool confirmation;
  final String? extendTimeId;
  final String? swapId;
  final String? fullName;

  const PostConfirmExtendTimeEvent(
    this.confirmation,
    this.extendTimeId,
    this.swapId,
    this.fullName,
  );

  @override
  List<Object?> get props => [
        confirmation,
        extendTimeId,
        swapId,
        fullName,
      ];
}

class DeleteCancelExtendTimeEvent extends TimeOperationEvent {
  final String? extendTimeId;

  const DeleteCancelExtendTimeEvent(
    this.extendTimeId,
  );

  @override
  List<Object?> get props => [
        extendTimeId,
      ];
}

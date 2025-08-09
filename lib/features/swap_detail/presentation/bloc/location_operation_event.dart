part of 'location_operation_bloc.dart';

abstract class LocationOperationEvent extends Equatable {
  const LocationOperationEvent();

  @override
  List<Object?> get props => [];
}

class PostChangeLocationEvent extends LocationOperationEvent {
  final String? userId;
  final Map<String, dynamic> requestData;

  const PostChangeLocationEvent(
    this.userId,
    this.requestData,
  );

  @override
  List<Object?> get props => [
        userId,
        requestData,
      ];
}

class PostConfirmChangeLocationEvent extends LocationOperationEvent {
  final bool confirmation;
  final String? swapLocationId;
  final String? fullName;

  const PostConfirmChangeLocationEvent(
    this.confirmation,
    this.swapLocationId,
    this.fullName,
  );

  @override
  List<Object?> get props => [
        confirmation,
        swapLocationId,
        fullName,
      ];
}

class DeleteCancelChangeLocationEvent extends LocationOperationEvent {
  final String? swapLocationId;
  final String? fullName;

  const DeleteCancelChangeLocationEvent(
    this.swapLocationId,
    this.fullName,
  );

  @override
  List<Object?> get props => [
        swapLocationId,
        fullName,
      ];
}

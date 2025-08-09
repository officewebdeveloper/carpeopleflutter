part of 'card_operation_bloc.dart';

abstract class CardOperationEvent extends Equatable {
  const CardOperationEvent();

  @override
  List<Object?> get props => [];
}

class PostAddCardEvent extends CardOperationEvent {
  final String userId;
  final Map<String, dynamic> requestData;

  const PostAddCardEvent(
    this.userId,
    this.requestData,
  );

  @override
  List<Object> get props => [
        userId,
        requestData,
      ];
}

class PutUpdateCardEvent extends CardOperationEvent {
  final BuildContext context;
  final String userId;
  final String? cardId;
  final Map<String, dynamic> requestData;

  const PutUpdateCardEvent(
    this.context,
    this.userId,
    this.cardId,
    this.requestData,
  );

  @override
  List<Object?> get props => [
        context,
        userId,
        cardId,
        requestData,
      ];
}

class DeleteCardEvent extends CardOperationEvent {
  final BuildContext context;
  final String? cardId;

  const DeleteCardEvent(
    this.context,
    this.cardId,
  );

  @override
  List<Object?> get props => [
        context,
        cardId,
      ];
}

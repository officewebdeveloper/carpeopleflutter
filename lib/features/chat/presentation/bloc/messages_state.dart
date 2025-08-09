import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../data/models/message_model.dart';

part 'messages_state.freezed.dart';

enum MessagesStatus { initial, loading, success, failure }

@freezed
class MessagesState with _$MessagesState {
  MessagesState._();
  factory MessagesState({
    required MessagesStatus status,
    required List<QueryDocumentSnapshot<MessageModel>> messages,
    required bool hasMoreData,
  }) = _MessagesState;

  List<QueryDocumentSnapshot<MessageModel>> get items => messages;

  factory MessagesState.initial() => MessagesState(
        status: MessagesStatus.initial,
        messages: const <QueryDocumentSnapshot<MessageModel>>[],
        hasMoreData: true,
      );
}

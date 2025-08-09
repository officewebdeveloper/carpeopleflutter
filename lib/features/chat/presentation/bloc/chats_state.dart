import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../data/models/chat_room_model.dart';

part 'chats_state.freezed.dart';

enum ChatsStatus { initial, loading, success, failure }

@freezed
class ChatsState with _$ChatsState {
  ChatsState._();
  factory ChatsState({
    required ChatsStatus status,
    required List<List<QueryDocumentSnapshot<ChatRoomModel>>> chatsPages,
    required bool hasMoreData,
  }) = _ChatsState;

  List<QueryDocumentSnapshot<ChatRoomModel>> get items =>
      chatsPages.expand((e) => e).toList();

  factory ChatsState.initial() => ChatsState(
        status: ChatsStatus.initial,
        chatsPages: const <List<QueryDocumentSnapshot<ChatRoomModel>>>[],
        hasMoreData: true,
      );
}

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../data/models/chat_room_model.dart';

part 'chats_event.freezed.dart';

@freezed
class ChatsEvent with _$ChatsEvent {
  const factory ChatsEvent.loadChatItems() = LoadChatItems;
  const factory ChatsEvent.loadNextChatItemsPage() = LoadNextChatItemsPage;
  const factory ChatsEvent.chatsPageUpdated(
    int pageNumber,
    List<QueryDocumentSnapshot<ChatRoomModel>> newPage,
  ) = ChatsPageUpdated;
  const factory ChatsEvent.chatsFailureEvent() = ChatsFailureEvent;
}

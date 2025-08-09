import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../data/models/message_model.dart';

part 'messages_event.freezed.dart';

@freezed
class MessagesEvent with _$MessagesEvent {
  const factory MessagesEvent.loadItems() = LoadItems;
  const factory MessagesEvent.loadNextItemsPage() = LoadNextItemsPage;
  const factory MessagesEvent.pageUpdated(
          int pageNumber, List<QueryDocumentSnapshot<MessageModel>> newPage) =
      PageUpdated;
  const factory MessagesEvent.failureEvent() = FailureEvent;
}

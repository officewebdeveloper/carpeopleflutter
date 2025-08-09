import 'package:cloud_firestore/cloud_firestore.dart';

import '../../data/models/message_model.dart';

abstract class MessageRepository {
  Stream<List<QueryDocumentSnapshot<MessageModel>>> getMessages({
    required String chatRoomId,
    DocumentSnapshot? documentSnapshot,
    int paginationSize = 20,
  });
}

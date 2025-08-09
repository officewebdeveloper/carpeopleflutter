import 'package:cloud_firestore/cloud_firestore.dart';

import '../../data/models/chat_room_model.dart';

abstract class ChatsRepository {
  Stream<List<QueryDocumentSnapshot<ChatRoomModel>>> getChats({
    DocumentSnapshot? documentSnapshot,
    int paginationSize = 20,
  });
}

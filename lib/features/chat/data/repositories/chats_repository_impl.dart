import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../domain/repositories/chats_repository.dart';
import '../models/chat_room_model.dart';

@LazySingleton(as: ChatsRepository)
class ChatsRepositoryImpl extends ChatsRepository {
  final _chatRoomsCollection =
      FirebaseFirestore.instance.collection(AppConsts.chatRooms);

  @override
  Stream<List<QueryDocumentSnapshot<ChatRoomModel>>> getChats({
    DocumentSnapshot? documentSnapshot,
    int paginationSize = 20,
  }) {
    if (documentSnapshot != null) {
      return _chatRoomsCollection
          .orderBy("UpdatedAt", descending: true)
          .where(
            "UsersInChat",
            arrayContains: FirebaseAuth.instance.currentUser!.uid,
          )
          .startAfterDocument(documentSnapshot)
          .limit(paginationSize)
          .withConverter<ChatRoomModel>(
            fromFirestore: (snapshot, options) =>
                ChatRoomModel.fromJson(snapshot.data()!),
            toFirestore: (chatItem, options) => chatItem.toJson(),
          )
          .snapshots()
          .map((snapshot) => snapshot.docs);
    } else {
      return _chatRoomsCollection
          .orderBy("UpdatedAt", descending: true)
          .where(
            "UsersInChat",
            arrayContains: FirebaseAuth.instance.currentUser!.uid,
          )
          .limit(paginationSize)
          .withConverter<ChatRoomModel>(
            fromFirestore: (snapshot, options) =>
                ChatRoomModel.fromJson(snapshot.data()!),
            toFirestore: (chatItem, options) => chatItem.toJson(),
          )
          .snapshots()
          .map((snapshot) => snapshot.docs);
    }
  }
}

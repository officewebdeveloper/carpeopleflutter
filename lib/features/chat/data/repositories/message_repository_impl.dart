import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../domain/repositories/message_repository.dart';
import '../models/message_model.dart';

@LazySingleton(as: MessageRepository)
class MessageRepositoryImpl extends MessageRepository {
  final _messagesCollection =
      FirebaseFirestore.instance.collection(AppConsts.messages);

  @override
  Stream<List<QueryDocumentSnapshot<MessageModel>>> getMessages({
    required String chatRoomId,
    DocumentSnapshot? documentSnapshot,
    int paginationSize = 20,
  }) {
    if (documentSnapshot != null) {
      return _messagesCollection
          .orderBy("CreatedAt", descending: true)
          .where(
            "AccessibleByUsers",
            arrayContains: FirebaseAuth.instance.currentUser!.uid,
          )
          .where("ChatRoomId", isEqualTo: chatRoomId)
          .startAfterDocument(documentSnapshot)
          .limit(paginationSize)
          .withConverter<MessageModel>(
            fromFirestore: (snapshot, options) =>
                MessageModel.fromJson(snapshot.data()!),
            toFirestore: (message, options) => message.toJson(),
          )
          .snapshots()
          .map((snapshot) => snapshot.docs);
    } else {
      return _messagesCollection
          .orderBy("CreatedAt", descending: true)
          .where(
            "AccessibleByUsers",
            arrayContains: FirebaseAuth.instance.currentUser!.uid,
          )
          .where("ChatRoomId", isEqualTo: chatRoomId)
          .limit(paginationSize)
          .withConverter<MessageModel>(
            fromFirestore: (snapshot, options) =>
                MessageModel.fromJson(snapshot.data()!),
            toFirestore: (message, options) => message.toJson(),
          )
          .snapshots()
          .map((snapshot) => snapshot.docs);
    }
  }
}

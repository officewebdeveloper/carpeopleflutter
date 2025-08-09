import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/util/firebase_util.dart';
import '../../../chat/data/models/chat_room_model.dart';
import '../../../chat/data/models/message_model.dart';

class MessageCounter extends StatefulWidget {
  const MessageCounter({
    Key? key,
    required this.top,
    required this.left,
  }) : super(key: key);
  final double top;
  final double left;

  @override
  State<MessageCounter> createState() => _MessageCounterState();
}

class _MessageCounterState extends State<MessageCounter> {
  late Stream<List<QueryDocumentSnapshot<ChatRoomModel>>> _chats;
  int chatCount = 0;
  @override
  void initState() {
    super.initState();
    _chats = FirebaseFirestore.instance
        .collection(AppConsts.chatRooms)
        .orderBy("UpdatedAt", descending: true)
        .where(
          "UsersInChat",
          arrayContains: FirebaseAuth.instance.currentUser!.uid,
        )
        .limit(10)
        .withConverter<ChatRoomModel>(
          fromFirestore: (snapshot, options) =>
              ChatRoomModel.fromJson(snapshot.data()!),
          toFirestore: (chatItem, options) => chatItem.toJson(),
        )
        .snapshots()
        .map((snapshot) => snapshot.docs);
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: widget.top,
      left: widget.left,
      child: StreamBuilder<List<QueryDocumentSnapshot<ChatRoomModel>>>(
          stream: _chats,
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              getCount(snapshot.data ?? []);
              if (chatCount > 0) {
                return Container(
                  width: 15,
                  height: 15,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(7.5),
                    color: AppColors.greenColor,
                  ),
                  padding: const EdgeInsetsDirectional.only(top: 2),
                  alignment: Alignment.center,
                  child: Text(
                    chatCount < 10 ? chatCount.toString() : '+9',
                    style: TextStyles.textExtraSmallBold.copyWith(
                      color: Colors.white,
                    ),
                  ),
                );
              } else {
                return const Offstage();
              }
            } else {
              return const Offstage();
            }
          }),
    );
  }

  Future<void> getCount(
    List<QueryDocumentSnapshot<ChatRoomModel>> chats,
  ) async {
    try {
      int count = 0;
      for (var chat in chats) {
        final lastMessage = await FirebaseFirestore.instance
            .collection(AppConsts.messages)
            .orderBy("CreatedAt", descending: true)
            .where(
              "AccessibleByUsers",
              arrayContains: FirebaseUtil.auth.currentUser!.uid,
            )
            .where("ChatRoomId", isEqualTo: chat.data().chatRoomId)
            .limit(1)
            .withConverter<MessageModel>(
              fromFirestore: (snapshot, options) =>
                  MessageModel.fromJson(snapshot.data()!),
              toFirestore: (message, options) => message.toJson(),
            )
            .get();
        if (lastMessage.docs.isNotEmpty) {
          final msg = lastMessage.docs.first.data();
          if (msg.receiverId == FirebaseAuth.instance.currentUser!.uid &&
              !msg.isSeen!) {
            count = count + 1;
          }
        }
      }

      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          setState(() {
            chatCount = count;
          });
        } else {
          chatCount = count;
        }
      });
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }
}

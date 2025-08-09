// ignore_for_file: use_build_context_synchronously

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:get/get.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/enums/confirmation_action.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/util/firebase_util.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../data/models/block_model.dart';
import '../../data/models/chat_data_model.dart';
import '../../data/models/chat_room_model.dart';
import '../../data/models/message_delete_request_model.dart';
import '../../data/models/message_model.dart';
import '../../data/models/report_model.dart';
import '../bloc/chats_bloc.dart';
import '../bloc/chats_event.dart';
import '../bloc/messages_bloc.dart';
import '../bloc/messages_event.dart';
import '../bloc/messages_state.dart';
import '../cubit/chatting_with_cubit.dart';
import '../widgets/block_bottom_sheet.dart';
import '../widgets/chat_menu_bottom_sheet.dart';
import '../widgets/report_bottom_sheet.dart';
import 'chat_page.ui.dart';

class ChatPage extends StatefulWidget {
  static const String routeName = '/chat';

  const ChatPage({
    Key? key,
    required this.chatData,
  }) : super(key: key);

  final ChatDataModel? chatData;

  @override
  State<ChatPage> createState() => ChatPageController();
}

class ChatPageController extends State<ChatPage> {
  ChatDataModel? chatData;
  TextEditingController? messageController;
  ScrollController? scrollController;
  late ChattingWithCubit _chattingWithCubit;
  FocusNode focusNode = FocusNode();

  late final MessagesBloc _messagesBloc;
  final db = FirebaseFirestore.instance;
  final auth = FirebaseAuth.instance;
  late String myUid;
  late final DocumentReference<Map<String, dynamic>> myUserRef;
  final timestampData = {
    AppConsts.lastWriteTimestamp: FieldValue.serverTimestamp(),
  };

  bool isUserBlocked = false;

  late GetStorageController controller;

  @override
  void initState() {
    super.initState();
    _initComponent();
  }

  @override
  void dispose() {
    _chattingWithCubit.chattingWith("");
    messageController!.dispose();
    scrollController!.dispose();
    focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ChatPageView(this);

  void _initComponent() {
    chatData = widget.chatData;
    controller = Get.put(GetStorageController());
    messageController = TextEditingController();
    scrollController = ScrollController();
    scrollController!.addListener(_onScroll);
    myUid = auth.currentUser!.uid;
    myUserRef = db.collection(AppConsts.users).doc(myUid);
    Future.delayed(Duration.zero, () {
      _chattingWithCubit =
          BlocProvider.of<ChattingWithCubit>(context, listen: false);
      _chattingWithCubit.chattingWith(widget.chatData!.userId);
      _messagesBloc = BlocProvider.of<MessagesBloc>(context, listen: false);
      if (chatData!.userId.isNotEmpty) {
        isBlocked().then((isBlocked) {
          if (!isBlocked) {
            getLast20Messages().then(
              (value) => _messagesBloc.add(
                const LoadItems(),
              ),
            );
          } else {
            setState(() {
              isUserBlocked = true;
            });
          }
        });
      }
    });
  }

  void _onScroll() {
    if (AppUtil.isAtBottomOfPage(scrollController!)) {
      _messagesBloc.add(const LoadNextItemsPage());
    }
  }

  Future<void> onSendTap({bool sayHi = false}) async {
    try {
      if (myUid.isNotEmpty && chatData!.userId.isNotEmpty) {
        final message = sayHi
            ? AppLocalizations.of(context)!.sayHiMessage
            : messageController!.text.trim();
        final batch = db.batch();

        batch.update(myUserRef, {
          AppConsts.lastWriteTimestamp: FieldValue.serverTimestamp(),
        });

        final chatRoomRef = db
            .collection(AppConsts.chatRooms)
            .doc(chatData!.chatId)
            .withConverter<ChatRoomModel>(
              fromFirestore: (snapshot, options) =>
                  ChatRoomModel.fromJson(snapshot.data()!),
              toFirestore: (chatRoom, options) => chatRoom.toJson(),
            );

        final chatRoomData = await chatRoomRef.get();

        if (chatRoomData.exists) {
          if (chatRoomData.data() != null &&
              chatRoomData.data()!.usersInChat!.contains(myUid)) {
            if (chatRoomData.data()!.usersInChat!.contains(
                FirebaseUtil.getOtherUserId(chatRoomData.data()!.usersId))) {
              batch.update(chatRoomRef, {
                "UpdatedAt": FieldValue.serverTimestamp(),
              });
            } else {
              batch.update(chatRoomRef, {
                "UsersInChat": [
                  myUid,
                  FirebaseUtil.getOtherUserId(chatRoomData.data()!.usersId),
                ],
                "UpdatedAt": FieldValue.serverTimestamp(),
              });
            }
          } else {
            batch.update(chatRoomRef, {
              "UsersInChat": [
                myUid,
                FirebaseUtil.getOtherUserId(chatRoomData.data()!.usersId),
              ],
              "UpdatedAt": FieldValue.serverTimestamp(),
            });
          }
        } else {
          batch.set(
            chatRoomRef,
            ChatRoomModel(
              chatRoomId: chatData!.chatId,
              usersInChat: [
                myUid,
                chatData!.userId,
              ],
              usersId: [
                myUid,
                chatData!.userId,
              ],
              usersBackendId: [
                controller.getUserId,
                chatData!.userUUID,
              ],
              createdAt: FieldValue.serverTimestamp(),
              updatedAt: FieldValue.serverTimestamp(),
            ),
          );
        }

        final messageRef = db.collection(AppConsts.messages).doc();

        batch.set(
          messageRef,
          MessageCreator(
            messageId: messageRef.id,
            chatRoomId: chatData!.chatId,
            accessibleByUsers: [
              myUid,
              chatData!.userId,
            ],
            senderId: myUid,
            receiverId: chatData!.userId,
            message: message,
            isNotificationSent: false,
            isSeen: false,
            createdAt: FieldValue.serverTimestamp(),
            updatedAt: FieldValue.serverTimestamp(),
          ).toJson(),
        );

        batch.commit().then((value) => debugPrint("Message sent"));
      }
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }

  void onChatMenuPressed() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => ChatMenutBottomSheet(
        onReportTap: showReportBottomSheet,
        onBlockTap: showBlockBottomSheet,
        onDeleteChatTap: showDeleteChatBottomSheet,
      ),
    );
  }

  void showReportBottomSheet() {
    Navigator.pop(context);

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => ReportBottomSheet(
        chatData: widget.chatData!,
        onReportTap: onReportOrBlockTap,
      ),
    );
  }

  Future<void> getLast20Messages() async {
    await FirebaseFirestore.instance
        .collection(AppConsts.messages)
        .orderBy("CreatedAt", descending: true)
        .where(
          "AccessibleByUsers",
          arrayContains: FirebaseAuth.instance.currentUser!.uid,
        )
        .where("ChatRoomId", isEqualTo: widget.chatData?.chatId ?? "")
        .limit(AppConsts.paginationSize)
        .withConverter<MessageModel>(
          fromFirestore: (snapshot, options) =>
              MessageModel.fromJson(snapshot.data()!),
          toFirestore: (message, options) => message.toJson(),
        )
        .get(const GetOptions(source: Source.server));
  }

  void showBlockBottomSheet() {
    Navigator.pop(context);

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => BlockBottomSheet(
        chatData: widget.chatData!,
        blockTap: onReportOrBlockTap,
      ),
    );
  }

  void showDeleteChatBottomSheet() {
    Navigator.pop(context);
    AppUtil.showConfirmBottomSheet(
      context,
      confirmationAction: ConfirmationAction.delete,
      title: AppLocalizations.of(context)!.deleteChat,
      message:
          "${AppLocalizations.of(context)!.areYouSureYouWantToDeleteThisChatWith} ${widget.chatData!.username}${AppLocalizations.of(context)!.questionMark}",
      yesAction: deleteChat,
      yesTitle: AppLocalizations.of(context)!.deleteChat,
      noAction: () {},
      noTitle: AppLocalizations.of(context)!.cancel,
    );
  }

  Future<bool> isBlocked() async {
    final blockData = await db
        .collection(AppConsts.blocks)
        .doc(AppConsts.blocksDocument)
        .collection(myUid)
        .doc(widget.chatData!.userId)
        .get();

    return blockData.data() != null;
  }

  Future<void> deleteChat() async {
    try {
      AppUtil.showLoading(context);
      final batch = db.batch();

      batch.update(
        myUserRef,
        timestampData,
      );

      final deleteChatRef =
          db.collection(AppConsts.messageDeleteRequests).doc();

      final chatRoomRef =
          db.collection(AppConsts.chatRooms).doc(widget.chatData!.chatId);

      batch.update(chatRoomRef, {
        "UsersInChat": FieldValue.arrayRemove([myUid]),
      });

      batch.set(
        deleteChatRef,
        MessageDeleteRequestModel(
          messageDeleteRequestId: deleteChatRef.id,
          chatRoomId: widget.chatData!.chatId,
          userId: myUid,
          isDone: false,
          createdAt: FieldValue.serverTimestamp(),
          updatedAt: FieldValue.serverTimestamp(),
        ).toJson(),
      );

      await batch.commit();
      Navigator.pop(context);
      Navigator.pop(context);
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }

  Future<void> onReportOrBlockTap(
    bool blockUser,
    bool reportUser,
    bool deleteChat,
  ) async {
    try {
      Navigator.pop(context);
      AppUtil.showLoading(context);
      final batch = db.batch();

      batch.update(
        myUserRef,
        timestampData,
      );

      if (blockUser && chatData!.userId.isNotEmpty) {
        final blockRef = db
            .collection(AppConsts.blocks)
            .doc(AppConsts.blocksDocument)
            .collection(myUid)
            .doc(chatData!.userId);

        batch.set(
          blockRef,
          BlockModel(
            blockerUserId: myUid,
            blockedUserId: widget.chatData!.userId,
            createdAt: FieldValue.serverTimestamp(),
            updatedAt: FieldValue.serverTimestamp(),
          ).toJson(),
        );
      }

      if (reportUser) {
        final reports = db.collection(AppConsts.reports);
        final reportsData = await reports
            .orderBy("CreatedAt", descending: true)
            .where("ReporterId", isEqualTo: myUid)
            .where("ReporteeId", isEqualTo: widget.chatData!.userId)
            .limit(20)
            .withConverter<ReportModel>(
              fromFirestore: (snapshot, options) =>
                  ReportModel.fromJson(snapshot.data()!),
              toFirestore: (report, options) => report.toJson(),
            )
            .get();
        DocumentReference<ReportModel>? unResolvedReport;
        for (var report in reportsData.docs) {
          if (report.data().isResolved != null && !report.data().isResolved!) {
            unResolvedReport = report.reference;
            break;
          }
        }
        if (unResolvedReport != null) {
          batch.update(unResolvedReport, {
            "UpdatedAt": FieldValue.serverTimestamp(),
          });
        } else {
          final reportRef = reports.doc();
          batch.set(
            reportRef,
            ReportModel(
              reportId: reportRef.id,
              chatRoomId: widget.chatData!.chatId,
              reporteeId: widget.chatData!.userId,
              reporterId: myUid,
              isResolved: false,
              createdAt: FieldValue.serverTimestamp(),
              updatedAt: FieldValue.serverTimestamp(),
            ).toJson(),
          );
        }
      }

      final deleteChatRef =
          db.collection(AppConsts.messageDeleteRequests).doc();
      final chatRoomRef =
          db.collection(AppConsts.chatRooms).doc(widget.chatData!.chatId);

      if (deleteChat) {
        batch.update(chatRoomRef, {
          "UsersInChat": FieldValue.arrayRemove([myUid]),
        });
        batch.set(
          deleteChatRef,
          MessageDeleteRequestModel(
            messageDeleteRequestId: deleteChatRef.id,
            chatRoomId: widget.chatData!.chatId,
            userId: myUid,
            isDone: false,
            createdAt: FieldValue.serverTimestamp(),
            updatedAt: FieldValue.serverTimestamp(),
          ).toJson(),
        );
      }

      await batch.commit();
      if (blockUser) {
        bool blocked = await isBlocked();
        if (blocked) {
          setState(() {
            isUserBlocked = true;
          });
        }
      }
      Navigator.pop(context);
      if (deleteChat) {
        Navigator.pop(context);
      }
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }

  Future<void> onUnblockTap() async {
    try {
      AppUtil.showLoading(context);
      final batch = db.batch();

      batch.update(myUserRef, timestampData);

      if (chatData!.userId.isNotEmpty) {
        final blockRef = db
            .collection(AppConsts.blocks)
            .doc(AppConsts.blocksDocument)
            .collection(myUid)
            .doc(chatData!.userId);

        batch.delete(blockRef);
      }

      await batch.commit();

      bool blocked = await isBlocked();

      if (!blocked) {
        setState(() {
          isUserBlocked = false;
        });
      }
      Navigator.pop(context);
      if (_messagesBloc.state.status == MessagesStatus.initial) {
        _messagesBloc.add(const LoadItems());
      }
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }

  Future<bool> onPop() async {
    BlocProvider.of<ChatsBloc>(context, listen: false)
        .add(const LoadChatItems());
    return true;
  }
}

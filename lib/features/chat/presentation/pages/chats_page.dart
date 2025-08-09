import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:get/get.dart';

import '../../../../core/util/app_util.dart';
import '../../../../core/util/firebase_util.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../data/models/chat_data_model.dart';
import '../../data/models/chat_room_model.dart';
import '../bloc/chats_bloc.dart';
import '../bloc/chats_event.dart';
import 'chat_page.dart';
import 'chats_page.ui.dart';

class ChatsPage extends StatefulWidget {
  static const String routeName = '/chatsPage';

  const ChatsPage({Key? key}) : super(key: key);

  @override
  State<ChatsPage> createState() => ChatsPageController();
}

class ChatsPageController extends State<ChatsPage> {
  late ChatsBloc _chatsBloc;
  final auth = FirebaseAuth.instance;
  bool isLoggedIn = false;
  late ScrollController scrollController;
  late Stream<QuerySnapshot<ChatRoomModel>> chatsQuery;

  AppLocalizations? locale;
  GetStorageController? controller;
  @override
  void initState() {
    super.initState();
    scrollController = ScrollController();
    controller = Get.put(GetStorageController());
    if (auth.currentUser != null && controller!.getIsLoggedIn) {
      isLoggedIn = true;

      Future.delayed(Duration.zero, () {
        _chatsBloc = BlocProvider.of<ChatsBloc>(context, listen: false);
        _chatsBloc.add(const LoadChatItems());
      });
      scrollController.addListener(_onScroll);
    }
  }

  @override
  Widget build(BuildContext context) {
    locale = AppLocalizations.of(context)!;

    return ChatsPageView(this);
  }

  void _onScroll() {
    if (AppUtil.isAtBottomOfPage(scrollController)) {
      _chatsBloc.add(const LoadNextChatItemsPage());
    }
  }

  void onChatListItemTap(
    ChatRoomModel chatItem,
    String name,
    String image,
    String userBackendId,
  ) {
    Navigator.pushNamed(
      context,
      ChatPage.routeName,
      arguments: ChatDataModel(
        username: name,
        userImage: image,
        chatId: chatItem.chatRoomId!,
        userId: FirebaseUtil.getOtherUserId(chatItem.usersId),
        userUUID: userBackendId,
        myId: FirebaseUtil.auth.currentUser!.uid,
        myUUID: controller!.getUserId,
      ),
    );
  }
}

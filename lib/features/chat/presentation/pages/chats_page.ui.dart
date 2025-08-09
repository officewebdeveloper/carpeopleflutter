import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/app_constants/app_images.dart';
import '../../../../core/widgets/adaptive_scaffold.dart';
import '../../../../core/widgets/android_app_bar.dart';
import '../../../../core/widgets/back_button.dart';
import '../../../../core/widgets/custom_error_widget.dart';
import '../../../../core/widgets/custom_loading_widget.dart';
import '../../../../core/widgets/ios_navigation_bar.dart';
import '../../../../core/widgets/widget_view.dart';
import '../bloc/chats_bloc.dart';
import '../bloc/chats_state.dart';
import '../widgets/chat_list_item.dart';
import 'chats_page.dart';

class ChatsPageView extends WidgetView<ChatsPage, ChatsPageController> {
  const ChatsPageView(
    ChatsPageController state, {
    Key? key,
  }) : super(state, key: key);

  @override
  Widget build(BuildContext context) {
    return AdaptiveScaffold(
      appBar: AndroidAppBar(
        title: state.locale!.chatTitle,
        leading: CustomBackButton(context),
      ),
      cupertinoNavBar: IOSNavigationBar(
        title: state.locale!.chatTitle,
        leading: CustomBackButton(context),
      ),
      body: Column(
        children: [
          Expanded(
            child: BlocBuilder<ChatsBloc, ChatsState>(
              builder: (context, chatsState) {
                if (chatsState.status == ChatsStatus.initial) {
                  return const CustomLoadingWidget(pop: true);
                }
                if (chatsState.status == ChatsStatus.failure) {
                  return Center(
                    child: CustomErrorWidget(
                      svgImage: AppImages.vectorConnectionTimedOut,
                      svgWidth: 180,
                      svgHeight: 180,
                      title: AppLocalizations.of(context)!.serverFailure,
                      message:
                          AppLocalizations.of(context)!.serverFailureDetail,
                    ),
                  );
                }

                if (chatsState.status == ChatsStatus.loading &&
                    chatsState.items.isEmpty) {
                  return const CustomLoadingWidget(pop: true);
                }

                if (chatsState.status == ChatsStatus.success &&
                    chatsState.items.isEmpty) {
                  return const _NoChatFound();
                }

                return ListView.builder(
                  padding: EdgeInsets.zero,
                  itemCount: chatsState.hasMoreData
                      ? chatsState.items.length + 1
                      : chatsState.items.length,
                  controller: state.scrollController,
                  itemBuilder: (context, index) {
                    return index >= chatsState.items.length
                        ? const _LoadingIndicator()
                        : ChatListItem(
                            chatItem: chatsState.items[index].data(),
                            onTap: (name, image, userBackendId) =>
                                state.onChatListItemTap(
                              chatsState.items[index].data(),
                              name,
                              image,
                              userBackendId,
                            ),
                          );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _LoadingIndicator extends StatelessWidget {
  const _LoadingIndicator({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.center,
      child: Container(
        margin: const EdgeInsetsDirectional.only(top: 8, bottom: 8),
        width: 30,
        height: 30,
        child: const CircularProgressIndicator(),
      ),
    );
  }
}

class _NoChatFound extends StatelessWidget {
  const _NoChatFound({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context);
    return Center(
      child: CustomErrorWidget(
        svgImage: AppImages.vectorNoChatFound,
        svgWidth: 190,
        svgHeight: 190,
        title: locale!.noChatFound,
        message: locale.clickChat,
        // firstButtonTitle: "Go to chat",
        // firstOnTap: () {
        //   Navigator.pushNamed(
        //     context,
        //     ChatPage.routeName,
        //     arguments: ChatDataModel(
        //       username: "Yasin Fouladi",
        //       userImage: "",
        //       chatId: FirebaseUtil.getChatId(
        //         FirebaseUtil.auth.currentUser!.uid,
        //         "1vVvBWxrXIaQSugtIYm0Q2v6vCt1",
        //       ),
        //       userId: "1vVvBWxrXIaQSugtIYm0Q2v6vCt1",
        //       userUUID: "",
        //       myId: FirebaseUtil.auth.currentUser!.uid,
        //       myUUID: "",
        //     ),
        //   );
        // },
      ),
    );
  }
}

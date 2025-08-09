import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/util/firebase_util.dart';
import '../../../../core/util/time_util.dart';
import '../bloc/messages_state.dart';
import '../pages/chat_page.dart';
import 'chat_message_item.dart';

class MessagesListWidget extends StatelessWidget {
  const MessagesListWidget({
    Key? key,
    required this.state,
    required this.msgState,
  }) : super(key: key);

  final ChatPageController state;
  final MessagesState msgState;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      itemCount: msgState.hasMoreData
          ? msgState.items.length + 1
          : msgState.items.length,
      controller: state.scrollController,
      reverse: true,
      itemBuilder: (context, index) {
        return index >= msgState.items.length
            ? const _LoadingIndicator()
            : ChatMessageItem(
                messageText: msgState.items[index].data().message ?? "",
                messageTime: TimeUtil.getTimeAgo(
                  AppLocalizations.of(context)!,
                  msgState.items[index].data().createdAt != null
                      ? msgState.items[index].data().createdAt!.toDate()
                      : DateTime.now(),
                  inChat: true,
                ),
                messageSender: msgState.items[index].data().senderId! ==
                        FirebaseUtil.auth.currentUser!.uid
                    ? MessageSender.me
                    : MessageSender.other,
                isSeen: msgState.items[index].data().isSeen ?? false,
              );
      },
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
        margin: const EdgeInsetsDirectional.only(top: 4, bottom: 4),
        width: 20,
        height: 20,
        child: const CircularProgressIndicator(
          strokeWidth: 2,
        ),
      ),
    );
  }
}

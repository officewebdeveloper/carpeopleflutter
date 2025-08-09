import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:keyboard_dismisser/keyboard_dismisser.dart';

import '../../../../core/app_constants/app_images.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/util/time_util.dart';
import '../../../../core/widgets/adaptive_scaffold.dart';
import '../../../../core/widgets/android_app_bar.dart';
import '../../../../core/widgets/back_button.dart';
import '../../../../core/widgets/custom_error_widget.dart';
import '../../../../core/widgets/custom_loading_widget.dart';
import '../../../../core/widgets/http_error_widget.dart';
import '../../../../core/widgets/ios_navigation_bar.dart';
import '../../../../core/widgets/pagination_loading.dart';
import '../../../../core/widgets/widget_view.dart';
import '../../../chat/presentation/widgets/chat_message_item.dart';
import '../../data/models/ticket_message_model.dart';
import '../bloc/send_ticket_bloc.dart';
import '../bloc/ticket_messages_bloc.dart';
import '../widgets/support_message_text_field.dart';
import 'support_chat_page.dart';

class SupportChatPageView
    extends WidgetView<SupportChatPage, SupportChatPageController> {
  const SupportChatPageView(SupportChatPageController state, {Key? key})
      : super(state, key: key);

  @override
  Widget build(BuildContext context) {
    return AdaptiveScaffold(
      appBar: AndroidAppBar(
        title: state.title!,
        leading: CustomBackButton(context),
      ),
      cupertinoNavBar: IOSNavigationBar(
        title: state.title!,
        leading: CustomBackButton(context),
      ),
      body: KeyboardDismisser(
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: BlocListener<SendTicketBloc, SendTicketState>(
                  listener: state.sendTicketStateHandler,
                  child: BlocBuilder<TicketMessagesBloc, TicketMessagesState>(
                    builder: (context, tmState) {
                      if (tmState is TicketMessagesLoading) {
                        return const CustomLoadingWidget(pop: true);
                      } else if (tmState is TicketMessagesLoaded) {
                        final messages = state.messagesBloc.messages;
                        messages.insert(
                          0,
                          TicketMessageModel(
                            id: state.parentTicket!.id,
                            created: state.parentTicket!.created,
                            updated: state.parentTicket!.updated,
                            parentTicket: null,
                            message: state.parentTicket!.message,
                            status: state.parentTicket!.status,
                            statusTitle: state.parentTicket!.statusTitle,
                            admin: null,
                            files: null,
                          ),
                        );
                        return messages.isNotEmpty
                            ? ListView.builder(
                                controller: state.scrollController,
                                reverse: true,
                                padding: const EdgeInsetsDirectional.only(
                                  top: StyleConsts.margin,
                                  bottom: StyleConsts.margin,
                                ),
                                itemCount: state.messagesBloc.hasMore
                                    ? messages.length + 1
                                    : messages.length, //listOfMessages.length,
                                itemBuilder: (BuildContext context, int index) {
                                  if (index >= messages.length) {
                                    return const PaginationLoading();
                                  } else {
                                    return ChatMessageItem(
                                      messageSender:
                                          messages[index].admin == null
                                              ? MessageSender.me
                                              : MessageSender.other,
                                      messageText:
                                          messages[index].message ?? "N/A",
                                      messageTime: TimeUtil.getTimeAgo(
                                        AppLocalizations.of(context)!,
                                        messages[index].created!,
                                      ),
                                      isSeen: messages[index].status != null &&
                                          (messages[index].status == 1 ||
                                              messages[index].status == 2),
                                    );
                                  }
                                },
                              )
                            : Center(
                                child: CustomErrorWidget(
                                  svgImage: AppImages.vectorNoChatFound,
                                  svgWidth: 250,
                                  svgHeight: 150,
                                  title: AppLocalizations.of(context)!
                                      .noAnswerFound,
                                  message: AppLocalizations.of(context)!
                                      .yourTicketWillBeAnswered,
                                ),
                              );
                      } else if (tmState is TicketMessagesError) {
                        return HttpErrorWidget(
                          failure: tmState.failure,
                          onRetry: state.getData,
                        );
                      } else {
                        return const Offstage();
                      }
                    },
                  ),
                ),
              ),
              SupportMessageTextField(
                messageController: state.messageController,
                scrollController: state.scrollController,
                ticket: state.parentTicket,
                focusNode: state.focusNode,
                onSendTap: state.onSendTap,
              )
            ],
          ),
        ),
      ),
    );
  }
}

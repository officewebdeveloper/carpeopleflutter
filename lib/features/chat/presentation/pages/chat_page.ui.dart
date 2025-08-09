import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:keyboard_dismisser/keyboard_dismisser.dart';
import 'package:swappy/core/util/app_util.dart';

import '../../../../core/app_constants/app_icons.dart';
import '../../../../core/app_constants/app_images.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_field_decoration.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/widgets/adaptive_scaffold.dart';
import '../../../../core/widgets/back_button.dart';
import '../../../../core/widgets/custom_cupertino_nav.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../../../../core/widgets/custom_error_widget.dart';
import '../../../../core/widgets/custom_icon.dart';
import '../../../../core/widgets/custom_image.dart';
import '../../../../core/widgets/custom_loading_widget.dart';
import '../../../../core/widgets/widget_view.dart';
import '../../../profile/presentation/pages/chat_profile_page.dart';
import '../../data/models/chat_data_model.dart';
import '../bloc/messages_bloc.dart';
import '../bloc/messages_state.dart';
import '../widgets/block_widget.dart';
import '../widgets/messages_list_widget.dart';
import '../widgets/no_message_error_widget.dart';
import 'chat_page.dart';

class ChatPageView extends WidgetView<ChatPage, ChatPageController> {
  const ChatPageView(
    ChatPageController state, {
    Key? key,
  }) : super(state, key: key);

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: state.onPop,
      child: AdaptiveScaffold(
        appBar: _AndroidAppBar(
          chatData: state.chatData,
          onMenuPressed: state.onChatMenuPressed,
        ),
        cupertinoNavBar: _IOSNavigationBar(
          chatData: state.chatData,
          onMenuPressed: state.onChatMenuPressed,
        ),
        body: KeyboardDismisser(
          child: SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: state.isUserBlocked
                      ? BlockWidget(onUnblockTap: state.onUnblockTap)
                      : BlocBuilder<MessagesBloc, MessagesState>(
                          builder: (context, msgState) {
                            if (msgState.status == MessagesStatus.initial) {
                              return const CustomLoadingWidget(pop: true);
                            }
                            if (msgState.status == MessagesStatus.failure) {
                              return Center(
                                child: CustomErrorWidget(
                                  svgImage: AppImages.vectorConnectionTimedOut,
                                  svgWidth: 180,
                                  svgHeight: 180,
                                  title: AppLocalizations.of(context)!
                                      .serverFailure,
                                  message: AppLocalizations.of(context)!
                                      .serverFailureDetail,
                                ),
                              );
                            }

                            if (msgState.status == MessagesStatus.loading &&
                                msgState.items.isEmpty) {
                              return const CustomLoadingWidget(pop: true);
                            }

                            if (msgState.status == MessagesStatus.success &&
                                msgState.items.isEmpty) {
                              return NoMessageErrorWidget(
                                sayHi: () => state.onSendTap(sayHi: true),
                              );
                            }

                            return MessagesListWidget(
                              state: state,
                              msgState: msgState,
                            );
                          },
                        ),
                ),
                if (!state.isUserBlocked)
                  _MessageTextField(
                    chatData: state.chatData,
                    messageController: state.messageController,
                    scrollController: state.scrollController,
                    onSendTap: state.onSendTap,
                    focusNode: state.focusNode,
                  )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MenuIcon extends StatelessWidget {
  const _MenuIcon({
    Key? key,
    required this.onMenuPressed,
  }) : super(key: key);

  final VoidCallback onMenuPressed;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onMenuPressed,
      icon: const CustomIcon(icon: AppIcons.menuDot),
    );
  }
}

class _IOSNavigationBar extends StatelessWidget
    implements ObstructingPreferredSizeWidget {
  const _IOSNavigationBar({
    Key? key,
    required ChatDataModel? chatData,
    required this.onMenuPressed,
  })  : _chatData = chatData,
        super(key: key);

  final ChatDataModel? _chatData;
  final VoidCallback onMenuPressed;

  @override
  Widget build(BuildContext context) {
    return CustomCupertinoNavigationBar(
      backgroundColor: Colors.white,
      automaticallyImplyMiddle: false,
      automaticallyImplyLeading: false,
      leading: CustomBackButton(context),
      border: const Border(
        bottom: BorderSide(
          width: 1,
          color: AppColors.dividerColor,
        ),
      ),
      padding: EdgeInsetsDirectional.zero,
      middle: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          Navigator.of(context).pushNamed(
            ChatProfilePage.routeName,
            arguments: _chatData!.userUUID,
          );
        },
        child: Column(
          children: [
            Container(
              width: 32,
              height: 32,
              margin: const EdgeInsets.all(5),
              child: ClipOval(
                child: _chatData!.userImage.isNotEmpty
                    ? CustomImage(
                        imageUrl: AppUtil.resizeProfileImage(
                          32,
                          _chatData!.userImage,
                        ),
                        width: 32,
                        height: 32,
                        placeHolder: Image.asset(
                          AppImages.placeHolder,
                          height: 32,
                          width: 32,
                          fit: BoxFit.cover,
                        ),
                      )
                    : CircleAvatar(
                        child: Text(_chatData!.username.substring(0, 1)),
                      ),
              ),
            ),
            Center(
              child: Text(
                _chatData!.username,
                style: TextStyles.textSmallBold,
              ),
            ),
          ],
        ),
      ),
      trailing: _MenuIcon(onMenuPressed: onMenuPressed),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(72);

  @override
  bool shouldFullyObstruct(BuildContext context) {
    final Color backgroundColor =
        CupertinoDynamicColor.maybeResolve(Colors.white, context) ??
            CupertinoTheme.of(context).barBackgroundColor;
    return backgroundColor.alpha == 0xFF;
  }
}

class _AndroidAppBar extends StatelessWidget implements PreferredSizeWidget {
  const _AndroidAppBar({
    Key? key,
    required this.chatData,
    required this.onMenuPressed,
  }) : super(key: key);

  final ChatDataModel? chatData;
  final VoidCallback onMenuPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 72,
      child: AppBar(
        systemOverlayStyle: SystemUiOverlayStyle.dark,
        elevation: StyleConsts.appBarElevation,
        toolbarHeight: 72,
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: CustomDivider(),
        ),
        shadowColor: AppColors.shadowColor,
        leading: CustomBackButton(context),
        title: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            Navigator.of(context).pushNamed(
              ChatProfilePage.routeName,
              arguments: chatData!.userUUID,
            );
          },
          child: Column(
            children: [
              Container(
                width: 32,
                height: 32,
                margin: const EdgeInsets.all(5),
                child: ClipOval(
                  child: chatData!.userImage.isNotEmpty
                      ? CustomImage(
                          imageUrl: AppUtil.resizeProfileImage(
                            32,
                            chatData!.userImage,
                          ),
                          width: 32,
                          height: 32,
                          placeHolder: Image.asset(
                            AppImages.placeHolder,
                            height: 32,
                            width: 32,
                            fit: BoxFit.cover,
                          ),
                        )
                      : CircleAvatar(
                          backgroundColor: Colors.blue[50],
                          child: Text(
                            chatData!.username.substring(0, 1).toUpperCase(),
                            style: TextStyles.textSmallBold.copyWith(
                              color: AppColors.accentColor,
                            ),
                          ),
                        ),
                ),
              ),
              Center(
                child: Text(
                  chatData!.username,
                  style: TextStyles.textSmallBold,
                ),
              ),
            ],
          ),
        ),
        actions: [_MenuIcon(onMenuPressed: onMenuPressed)],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(72);
}

class _MessageTextField extends StatefulWidget {
  final TextEditingController? messageController;
  final ScrollController? scrollController;
  final ChatDataModel? chatData;
  final VoidCallback onSendTap;
  final FocusNode focusNode;

  const _MessageTextField({
    Key? key,
    required this.messageController,
    required this.scrollController,
    required this.chatData,
    required this.onSendTap,
    required this.focusNode,
  }) : super(key: key);

  @override
  State<_MessageTextField> createState() => _MessageTextFieldState();
}

class _MessageTextFieldState extends State<_MessageTextField> {
  bool _isSendActive = false;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const CustomDivider(),
        Container(
          constraints: const BoxConstraints(minHeight: 72),
          width: double.maxFinite,
          decoration: StyleConsts.footerDecoration,
          padding: const EdgeInsets.all(StyleConsts.padding),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Container(
                color: Colors.white,
                child: TextField(
                  textInputAction: TextInputAction.newline,
                  maxLines: 5,
                  minLines: 1,
                  focusNode: widget.focusNode,
                  keyboardType: TextInputType.multiline,
                  controller: widget.messageController,
                  onChanged: (value) {
                    if (widget.messageController!.text.isNotEmpty) {
                      setState(() {
                        _isSendActive = true;
                      });
                    } else if (widget.messageController!.text.isEmpty) {
                      setState(() {
                        _isSendActive = false;
                      });
                    }
                  },
                  decoration: TextFieldDecoration.inputDecorationMessage(
                    context,
                    AppLocalizations.of(context)!.writeSomething,
                    MouseRegion(
                      cursor: SystemMouseCursors.click,
                      child: GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () {
                          if (_isSendActive) {
                            if (widget.messageController!.text.isNotEmpty) {
                              widget.onSendTap();
                              setState(() {
                                _isSendActive = false;
                              });
                              widget.messageController!.clear();
                              widget.scrollController!.animateTo(0,
                                  duration: const Duration(milliseconds: 100),
                                  curve: Curves.linear);
                            } else {
                              setState(() {
                                _isSendActive = false;
                              });
                            }
                          }
                        },
                        child: Container(
                          width: 70,
                          height: 45,
                          alignment: Alignment.center,
                          child: Text(
                            AppLocalizations.of(context)!.send,
                            style: TextStyles.textMediumBold.copyWith(
                              color: _isSendActive
                                  ? AppColors.accentColor
                                  : AppColors.textSubtitleColor,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';

class ChatMessageItem extends StatelessWidget {
  final String? messageText;
  final String messageTime;
  final MessageSender messageSender;
  final bool? isSeen;

  const ChatMessageItem({
    Key? key,
    required this.messageSender,
    required this.messageText,
    required this.messageTime,
    required this.isSeen,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    //final double width = messageText.length < 6 ? 120 : null;
    final TextDirection currentDirection = Directionality.of(context);
    final bool isRTL = currentDirection == TextDirection.rtl;
    return Container(
      margin: const EdgeInsets.symmetric(
        vertical: 4,
        horizontal: StyleConsts.margin,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.max,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: messageSender == MessageSender.me
            ? isRTL
                ? MainAxisAlignment.start
                : MainAxisAlignment.end
            : isRTL
                ? MainAxisAlignment.end
                : MainAxisAlignment.start,
        children: [
          Container(
            // width: messageText.length < 30 ? width : 250,
            constraints: BoxConstraints(
              maxWidth: MediaQuery.of(context).size.width * 0.7,
            ),
            padding: const EdgeInsets.symmetric(
              horizontal: StyleConsts.padding,
              vertical: StyleConsts.margin,
            ),
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: const Color(0x07272a2c).withOpacity(0.03),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                  spreadRadius: 0,
                )
              ],
              borderRadius: messageSender == MessageSender.me
                  ? const BorderRadius.only(
                      topLeft: Radius.circular(StyleConsts.borderRadius),
                      bottomLeft: Radius.circular(StyleConsts.borderRadius),
                      bottomRight: Radius.circular(StyleConsts.borderRadius),
                    )
                  : const BorderRadius.only(
                      topRight: Radius.circular(StyleConsts.borderRadius),
                      bottomLeft: Radius.circular(StyleConsts.borderRadius),
                      bottomRight: Radius.circular(StyleConsts.borderRadius),
                    ),
              color: messageSender == MessageSender.me
                  ? AppColors.accentColor
                  : AppColors.othersMessageColor,
              border: messageSender == MessageSender.me
                  ? null
                  : Border.all(color: AppColors.borderColor2),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Text(
                  messageText!,
                  style: TextStyles.textTitleMedium.copyWith(
                    color: messageSender == MessageSender.me
                        ? Colors.black
                        : Colors.black,
                  ),
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    if (messageSender == MessageSender.me)
                      if (!isSeen!)
                        Column(
                          children: [
                            Icon(
                              MdiIcons.check,
                              color: messageSender == MessageSender.me
                                  ? Colors.black
                                  : const Color(0xff3e3d47).withOpacity(0.62),
                              size: 14,
                            ),
                            const SizedBox(height: 2),
                          ],
                        )
                      else
                        Column(
                          children: [
                            Icon(
                              MdiIcons.checkAll,
                              color: messageSender == MessageSender.me
                                  ? Colors.black
                                  : const Color(0xff3e3d47).withOpacity(0.62),
                              size: 14,
                            ),
                            const SizedBox(height: 2),
                          ],
                        ),
                    if (messageSender == MessageSender.me)
                      const SizedBox(width: 4),
                    Text(
                      messageTime,
                      style: TextStyles.textSmall.copyWith(
                        fontSize: 10,
                        color: messageSender == MessageSender.me
                            ? Colors.black
                            : const Color(0xff3e3d47).withOpacity(0.62),
                      ),
                    )
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}

enum MessageSender {
  me,
  other,
}

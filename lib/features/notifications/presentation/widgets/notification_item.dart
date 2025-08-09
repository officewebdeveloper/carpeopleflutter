import 'package:flutter/material.dart';

import '../../../../core/styles/style_consts.dart';
import '../../../profile/domain/entities/user.dart';
import 'notification_bottom_row.dart';
import 'notification_image.dart';
import 'notification_top_row.dart';

class NotificationItem extends StatelessWidget {
  final String? title;
  final String? description;
  final DateTime time;
  final String? image;
  final bool isNew;
  final bool isSystemMessage;
  final VoidCallback onTap;
  final User? user;

  const NotificationItem({
    Key? key,
    required this.title,
    required this.description,
    required this.time,
    required this.image,
    required this.isNew,
    required this.isSystemMessage,
    required this.onTap,
    required this.user,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          constraints: const BoxConstraints(minHeight: 80),
          decoration: StyleConsts.universalDecoration,
          margin: const EdgeInsetsDirectional.only(
            bottom: StyleConsts.margin,
            start: StyleConsts.margin,
            end: StyleConsts.margin,
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(width: StyleConsts.mediumMargin),
                  NotificationImage(
                    isSystemMessage: isSystemMessage,
                    image: image,
                    user: user,
                  ),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsetsDirectional.only(
                        top: StyleConsts.mediumMargin,
                        bottom: StyleConsts.mediumMargin,
                      ),
                      child: Row(
                        children: [
                          const SizedBox(width: StyleConsts.padding),
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                NotificationTopRow(
                                  title: title!,
                                  timeAgo: time,
                                  isNew: isNew,
                                ),
                                const SizedBox(height: StyleConsts.textMargin),
                                NotificationBottomRow(msg: description!)
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 24),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

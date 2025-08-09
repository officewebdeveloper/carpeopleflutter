import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/ticket_util.dart';
import '../../../../core/util/time_util.dart';
import '../../../../core/widgets/custom_badge.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../../domain/entities/ticket.dart';
import '../pages/support_chat_page.dart';

// ignore: must_be_immutable
class TicketItemWidget extends StatelessWidget {
  final Ticket ticket;
  TicketItemWidget({
    Key? key,
    required this.ticket,
  }) : super(key: key);

  AppLocalizations? _locale;

  @override
  Widget build(BuildContext context) {
    _locale = AppLocalizations.of(context);
    return Align(
      child: Container(
        width: double.infinity,
        margin: const EdgeInsetsDirectional.only(
          bottom: StyleConsts.margin,
          start: StyleConsts.margin,
          end: StyleConsts.margin,
        ),
        decoration: StyleConsts.universalDecoration,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () {
              Navigator.pushNamed(
                context,
                SupportChatPage.routeName,
                arguments: ticket,
              );
            },
            child: Container(
              margin: const EdgeInsetsDirectional.only(
                top: StyleConsts.mediumMargin,
                bottom: StyleConsts.mediumMargin,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      const SizedBox(width: StyleConsts.mediumMargin),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            ticket.subject ?? "N/A",
                            style: TextStyles.textTitleMediumBold,
                          ),
                          const SizedBox(height: StyleConsts.textMargin),
                          Text(
                            "#${ticket.ticketId ?? "N/A"}",
                            style: TextStyles.textSmall.copyWith(
                              color: AppColors.textSubtitleColor,
                            ),
                          )
                        ],
                      )
                    ],
                  ),
                  const CustomDivider(
                    verticalMargin: VerticalMargin.symmetric(
                      margin: StyleConsts.mediumMargin,
                    ),
                  ),
                  Row(
                    children: <Widget>[
                      const SizedBox(width: StyleConsts.mediumMargin),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              _locale!.dateCreated,
                              style: TextStyles.textMediumBold,
                            ),
                            Container(
                              margin: const EdgeInsets.only(
                                top: StyleConsts.textMargin,
                              ),
                              child: Text(
                                TimeUtil.formatCreateDate(ticket.created!),
                                style: TextStyles.textSmall.copyWith(
                                  color: AppColors.textSubtitleColor,
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              _locale!.status,
                              style: TextStyles.textMediumBold,
                            ),
                            Container(
                              margin: const EdgeInsets.only(
                                top: StyleConsts.textMargin,
                              ),
                              child: CustomBadge(
                                title: TicketUtil.getStatus(
                                  AppLocalizations.of(context)!,
                                  ticket.status as int?,
                                ),
                                color: TicketUtil.getStatusColor(
                                    ticket.status as int?),
                              ),
                            )
                          ],
                        ),
                      ),
                      const SizedBox(width: StyleConsts.mediumMargin),
                    ],
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

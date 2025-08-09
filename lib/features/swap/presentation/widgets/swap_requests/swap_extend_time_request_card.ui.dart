import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../../core/colors/app_colors.dart';
import '../../../../../core/enums/swap_change_sender.dart';
import '../../../../../core/enums/swap_origin.dart';
import '../../../../../core/styles/style_consts.dart';
import '../../../../../core/styles/text_styles.dart';
import '../../../../../core/util/currency_format.dart';
import '../../../../../core/util/get_storage_controller.dart';
import '../../../../../core/widgets/custom_button.dart';
import '../../../../../core/widgets/custom_card.dart';
import '../../../../../core/widgets/custom_divider.dart';
import '../../../../../core/widgets/from_to_date_widget.dart';
import '../../../../../core/widgets/widget_view.dart';
import '../../../../home/domain/entities/car_ad.dart';
import '../../../../swap_detail/domain/util/swap_util.dart';
import '../../../domain/entities/swap_request.dart';
import '../both_cars_info.dart';
import '../main_car_image.dart';
import '../request_user_info_section.dart';
import 'swap_extend_time_request_card.dart';

class SwapExtendTimeRequestCarView
    extends StatelessView<SwapExtendTimeRequestCard> {
  const SwapExtendTimeRequestCarView(SwapExtendTimeRequestCard widget,
      {Key? key})
      : super(widget, key: key);

  @override
  Widget build(BuildContext context) {
    return Align(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: StyleConsts.margin),
        child: CustomCard(
          topPadding: StyleConsts.mediumMargin,
          bottomPadding: StyleConsts.mediumMargin,
          bottomMargin: StyleConsts.margin,
          topMargin: 0,
          width: double.infinity,
          decoration: StyleConsts.universalDecoration,
          children: [
            RequestUserInfoSection(
              request: widget.request,
              isMe: widget.isMe(widget.scSender),
              swapOrigin: SwapOrigin.extendRequest,
            ),
            MainCarImageWidget(
              isMe: widget.isMe(widget.scSender),
              request: widget.request,
            ),
            BothCarsInfo(
              isMe: widget.isMe(widget.scSender),
              request: widget.request,
            ),
            const CustomDivider(
              verticalMargin: VerticalMargin.symmetric(
                margin: StyleConsts.padding,
              ),
            ),
            _OldDateRow(locale: widget.locale, request: widget.request),
            const CustomDivider(
              verticalMargin: VerticalMargin.symmetric(
                margin: StyleConsts.padding,
              ),
            ),
            _NewDateRow(locale: widget.locale, request: widget.request),
            const CustomDivider(
              verticalMargin: VerticalMargin.symmetric(
                margin: StyleConsts.padding,
              ),
            ),
            _IncomeCostRow(
              request: widget.request,
              locale: widget.locale,
              scSender: widget.scSender,
            ),
            const CustomDivider(
              verticalMargin: VerticalMargin.symmetric(
                margin: StyleConsts.padding,
              ),
            ),
            _CommissionRow(locale: widget.locale, request: widget.request),
            const CustomDivider(
              verticalMargin: VerticalMargin.symmetric(
                margin: StyleConsts.padding,
              ),
            ),
            _ActionButtonsRow(
              request: widget.request,
              onCancelOrRefuseTap: () => widget.onCancelOrRefuseTap(context),
              onContactOrAcceptTap: () => widget.onContactOrAcceptTap(context),
            )
          ],
        ),
      ),
    );
  }
}

class _ActionButtonsRow extends StatelessWidget {
  const _ActionButtonsRow({
    Key? key,
    required this.request,
    required this.onCancelOrRefuseTap,
    required this.onContactOrAcceptTap,
  }) : super(key: key);

  final SwapRequest request;
  final VoidCallback onCancelOrRefuseTap;
  final VoidCallback onContactOrAcceptTap;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context);
    return Container(
      margin: const EdgeInsetsDirectional.only(
        start: StyleConsts.mediumMargin,
        end: StyleConsts.mediumMargin,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Expanded(
            child: CustomButton(
              onTap: onCancelOrRefuseTap,
              title:
                  request.swapExtendTime!.last.senderId == controller.getUserId
                      ? locale!.cancelRequest
                      : locale!.refuse,
              width: double.infinity,
              margin: const EdgeInsetsDirectional.only(end: StyleConsts.margin),
              color: AppColors.lightButtonBG,
              textColor: AppColors.textSubtitleColor,
            ),
          ),
          Expanded(
            child: CustomButton(
              onTap: onContactOrAcceptTap,
              title:
                  request.swapExtendTime!.last.senderId == controller.getUserId
                      ? locale.contact
                      : locale.accept,
              width: double.infinity,
              margin:
                  const EdgeInsetsDirectional.only(start: StyleConsts.margin),
            ),
          )
        ],
      ),
    );
  }
}

class _CommissionRow extends StatelessWidget {
  const _CommissionRow({
    Key? key,
    required AppLocalizations? locale,
    required this.request,
  })  : _locale = locale,
        super(key: key);

  final AppLocalizations? _locale;
  final SwapRequest request;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsetsDirectional.only(start: 22),
      child: Row(
        children: <Widget>[
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                _locale!.swappyCommission,
                style: TextStyles.textMediumBold,
              ),
              const SizedBox(height: StyleConsts.textMargin),
              Text(
                request.extendDaysTotalCommission == 0
                    ? _locale!.free
                    : '${_locale!.currency} ${addSpaces(request.extendDaysTotalCommission ?? -1)}',
                style: TextStyles.textSmall.copyWith(
                  color: AppColors.textSubtitleColor,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _IncomeCostRow extends StatelessWidget {
  const _IncomeCostRow({
    Key? key,
    required this.request,
    required AppLocalizations? locale,
    required this.scSender,
  })  : _locale = locale,
        super(key: key);

  final SwapRequest request;
  final SwapChangeSender scSender;
  final AppLocalizations? _locale;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsetsDirectional.only(start: StyleConsts.mediumMargin),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  SwapUtil.swapDailyTitle(
                    _locale!,
                    scSender == SwapChangeSender.me,
                    request,
                  ),
                  style: TextStyles.textMediumBold,
                ),
                const SizedBox(height: StyleConsts.textMargin),
                Text(
                  request.perDayReceiverIncome == 0
                      ? _locale!.free
                      : '${_locale!.currency} ${addSpaces(request.perDayReceiverIncome! >= 0 ? request.perDayReceiverIncome : request.perDayReceiverIncome!.abs())}',
                  style: TextStyles.textSmall.copyWith(
                    color: AppColors.textSubtitleColor,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: StyleConsts.margin),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  SwapUtil.swapTotalAmountTitle(
                    _locale,
                    scSender == SwapChangeSender.me,
                    request,
                  ),
                  style: TextStyles.textMediumBold,
                ),
                const SizedBox(height: StyleConsts.textMargin),
                Text(
                  request.totalReceiverIncome == 0
                      ? _locale!.free
                      : '${_locale!.currency} ${addSpaces(request.extendDays! * request.perDayReceiverIncome!.abs())}',
                  style: TextStyles.textSmall.copyWith(
                    color: AppColors.textSubtitleColor,
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}

class _OldDateRow extends StatelessWidget {
  const _OldDateRow({
    Key? key,
    required AppLocalizations? locale,
    required this.request,
  })  : _locale = locale,
        super(key: key);

  final AppLocalizations? _locale;
  final SwapRequest request;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsetsDirectional.only(start: StyleConsts.mediumMargin),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  _locale!.oldRequestDate,
                  style: TextStyles.textMediumBold,
                ),
                const SizedBox(height: StyleConsts.textMargin),
                if (request.fromToDates!.isNotEmpty)
                  FromToDateWidget(
                    fromToDates: request.fromToDates,
                  )
                else
                  Text(
                    _locale!.notAvailable,
                    style: TextStyles.textSmall.copyWith(
                      color: AppColors.textSubtitleColor,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: StyleConsts.margin),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  _locale!.oldTotalDays,
                  style: TextStyles.textMediumBold,
                ),
                const SizedBox(height: StyleConsts.textMargin),
                Text(
                  '${request.swapDays} ${_locale!.day}',
                  style: TextStyles.textSmall.copyWith(
                    color: AppColors.textSubtitleColor,
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}

class _NewDateRow extends StatelessWidget {
  const _NewDateRow({
    Key? key,
    required AppLocalizations? locale,
    required this.request,
  })  : _locale = locale,
        super(key: key);

  final AppLocalizations? _locale;
  final SwapRequest request;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsetsDirectional.only(start: StyleConsts.mediumMargin),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  _locale!.newRequestedDate,
                  style: TextStyles.textMediumBold,
                ),
                const SizedBox(height: StyleConsts.textMargin),
                FromToDateWidget(fromToDates: [
                  FromTo(
                    from: request.swapExtendTime!.last.fromToDates != null
                        ? request.swapExtendTime!.last.fromToDates!.from
                        : DateTime.now(),
                    id: '',
                    to: request.swapExtendTime!.last.fromToDates != null
                        ? request.swapExtendTime!.last.fromToDates!.to
                        : DateTime.now(),
                  )
                ])
              ],
            ),
          ),
          const SizedBox(width: StyleConsts.margin),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  _locale!.newTotalDays,
                  style: TextStyles.textMediumBold,
                ),
                const SizedBox(height: StyleConsts.textMargin),
                Text(
                  '${request.totalDays} ${_locale!.day}',
                  style: TextStyles.textSmall.copyWith(
                    color: AppColors.textSubtitleColor,
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}

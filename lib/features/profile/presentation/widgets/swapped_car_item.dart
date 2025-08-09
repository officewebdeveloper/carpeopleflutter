import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

import '../../../../core/app_constants/app_images.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/enums/extend_status.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../../../../core/widgets/custom_image.dart';
import '../../../../core/widgets/custom_rating_bar.dart';
import '../../../../core/widgets/custom_row.dart';
import '../../../../core/widgets/from_to_date_widget.dart';
import '../../../home/domain/entities/car_ad.dart';
import '../../../swap/domain/entities/swap_request.dart';
import '../../../swap_detail/domain/util/swap_util.dart';
import '../../../swap_detail/presentation/pages/swap_detail_page.dart';
import '../../../swap_detail/presentation/widgets/rating_bottom_sheet.dart';
import '../../domain/entities/comment.dart';
import '../bloc/swap_history_bloc.dart';
import 'rated_bottom_sheet.dart';

// ignore: must_be_immutable

class SwappedCarItem extends StatefulWidget {
  final SwapRequest swap;
  final String swapCarName;
  final String yourCarName;
  final String? swapCarImage;
  final String? yourCarImage;
  final bool isMe;
  final List<Comment>? userRates;

  const SwappedCarItem({
    Key? key,
    required this.swap,
    required this.swapCarName,
    required this.yourCarName,
    required this.swapCarImage,
    required this.yourCarImage,
    required this.isMe,
    required this.userRates,
  }) : super(key: key);

  @override
  State<SwappedCarItem> createState() => _SwappedCarItemState();
}

class _SwappedCarItemState extends State<SwappedCarItem> {
  Comment? rate;

  @override
  void initState() {
    super.initState();
    rate = getRate();
  }

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    return Center(
      child: Container(
        margin: const EdgeInsetsDirectional.only(
          bottom: StyleConsts.margin,
          start: StyleConsts.margin,
          end: StyleConsts.margin,
        ),
        decoration: StyleConsts.universalDecoration,
        width: double.infinity,
        child: Column(
          children: <Widget>[
            _UserCarInfo(widget: widget, locale: locale),
            const SizedBox(height: StyleConsts.padding),
            _SwapCarInfo(widget: widget, locale: locale),
            const CustomDivider(
              verticalMargin: VerticalMargin.symmetric(
                margin: StyleConsts.padding,
              ),
            ),
            _SwapDateSection(widget: widget, locale: locale),
            const CustomDivider(
              verticalMargin: VerticalMargin.symmetric(
                margin: StyleConsts.padding,
              ),
            ),
            _DailyFeeSection(widget: widget, locale: locale),
            const CustomDivider(
              verticalMargin: VerticalMargin.symmetric(
                margin: StyleConsts.padding,
              ),
            ),
            _RateSwapButton(
              rate: rate,
              locale: locale,
              onRateTap: onRateTap,
            ),
            _SwapInfoButton(
              widget: widget,
              locale: locale,
              onSwapInfoTap: onSwapInfoTap,
            )
          ],
        ),
      ),
    );
  }

  void onSwapInfoTap() {
    Navigator.of(context).pushNamed(
      SwapDetailPage.routeName,
      arguments: [
        true,
        widget.swap,
      ],
    );
  }

  void onRateTap() {
    try {
      if (rate == null) {
        showMaterialModalBottomSheet(
          backgroundColor: Colors.transparent,
          context: context,
          builder: (context) => RatingBottomSheet(
            request: widget.swap,
            isFromSwappedCars: true,
            index: 0,
            isMe: widget.isMe,
          ),
        ).then((value) {
          if (value != null && value) {
            BlocProvider.of<SwapHistoryBloc>(
              context,
              listen: false,
            ).add(GetSwapHistoryEvent(
              controller.getUserId,
            ));
          }
        });
      } else {
        showMaterialModalBottomSheet(
          backgroundColor: Colors.transparent,
          context: context,
          builder: (context) => RatedBottomSheet(
            comment: rate,
          ),
        );
      }
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }

  Comment? getRate() {
    try {
      if (widget.userRates != null && widget.userRates!.isNotEmpty) {
        for (var i = 0; i < widget.userRates!.length; i++) {
          if (widget.userRates![i].swap != null &&
              widget.userRates![i].swap!.id == widget.swap.id) {
            return widget.userRates![i];
          }
        }
      } else {
        return null;
      }

      return null;
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
      return null;
    }
  }
}

class _SwapInfoButton extends StatelessWidget {
  const _SwapInfoButton({
    Key? key,
    required this.widget,
    required AppLocalizations locale,
    required this.onSwapInfoTap,
  })  : _locale = locale,
        super(key: key);

  final SwappedCarItem widget;
  final AppLocalizations _locale;
  final VoidCallback onSwapInfoTap;

  @override
  Widget build(BuildContext context) {
    return CustomButton(
      onTap: onSwapInfoTap,
      title: _locale.swapDetail,
      width: double.maxFinite,
      margin: const EdgeInsetsDirectional.only(
        top: 8,
        bottom: StyleConsts.mediumMargin,
        start: StyleConsts.mediumMargin,
        end: StyleConsts.mediumMargin,
      ),
      color: AppColors.lightButtonBG,
      textColor: AppColors.textSubtitleColor,
    );
  }
}

class _RateSwapButton extends StatelessWidget {
  const _RateSwapButton({
    Key? key,
    required this.rate,
    required AppLocalizations locale,
    required this.onRateTap,
  })  : _locale = locale,
        super(key: key);

  final Comment? rate;
  final AppLocalizations _locale;
  final VoidCallback onRateTap;

  @override
  Widget build(BuildContext context) {
    if (rate != null) {
      return GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onRateTap,
        child: Column(
          children: [
            CustomRow(
              horizontalMargin: const HorizontalMargin.symmetric(
                margin: StyleConsts.mediumMargin,
              ),
              child: Text(
                _locale.swappingPartnerWasRated,
                style: TextStyles.textMediumBold,
              ),
            ),
            const SizedBox(height: StyleConsts.textMargin),
            CustomRow(
              horizontalMargin: const HorizontalMargin.symmetric(
                margin: StyleConsts.mediumMargin,
              ),
              child: CustomRatingBar(
                rating: rate!.score ?? 0,
                size: 14,
              ),
            ),
            const SizedBox(height: StyleConsts.textMargin),
            CustomRow(
              horizontalMargin: const HorizontalMargin.symmetric(
                margin: StyleConsts.mediumMargin,
              ),
              child: Text(
                rate!.comment ?? "",
                style: TextStyles.textSmall.copyWith(
                  color: AppColors.textSubtitleColor,
                ),
              ),
            ),
            const CustomDivider(
              verticalMargin: VerticalMargin(
                top: StyleConsts.padding,
                bottom: StyleConsts.textMargin,
              ),
            )
          ],
        ),
      );
    } else {
      return CustomButton(
        onTap: onRateTap,
        title: rate == null ? _locale.rateThisSwap : _locale.viewRate,
        width: double.maxFinite,
        height: StyleConsts.buttonHeight,
        margin: const EdgeInsetsDirectional.only(
          start: StyleConsts.mediumMargin,
          end: StyleConsts.mediumMargin,
        ),
      );
    }
  }
}

class _DailyFeeSection extends StatelessWidget {
  const _DailyFeeSection({
    Key? key,
    required this.widget,
    required AppLocalizations locale,
  })  : _locale = locale,
        super(key: key);

  final SwappedCarItem widget;
  final AppLocalizations _locale;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        const SizedBox(width: StyleConsts.mediumMargin),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Container(
                margin: const EdgeInsetsDirectional.only(bottom: 6),
                child: Text(
                  SwapUtil.swapDailyTitle(
                    _locale,
                    widget.isMe,
                    widget.swap,
                  ),
                  style: TextStyles.textMediumBold,
                ),
              ),
              Text(
                SwapUtil.swapDailyValue(
                  _locale,
                  widget.isMe,
                  widget.swap,
                ),
                style: TextStyles.textSmall.copyWith(
                  color: AppColors.textSubtitleColor,
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Container(
                margin: const EdgeInsetsDirectional.only(bottom: 6),
                child: Text(
                  SwapUtil.swapTotalAmountTitle(
                    _locale,
                    widget.isMe,
                    widget.swap,
                  ),
                  style: TextStyles.textMediumBold,
                ),
              ),
              Text(
                SwapUtil.swapTotalAmountValue(
                  _locale,
                  widget.isMe,
                  widget.swap,
                ),
                style: TextStyles.textSmall.copyWith(
                  color: AppColors.textSubtitleColor,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: StyleConsts.mediumMargin),
      ],
    );
  }
}

class _SwapDateSection extends StatelessWidget {
  const _SwapDateSection({
    Key? key,
    required this.widget,
    required AppLocalizations locale,
  })  : _locale = locale,
        super(key: key);

  final SwappedCarItem widget;
  final AppLocalizations _locale;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        const SizedBox(width: StyleConsts.mediumMargin),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Container(
                margin: const EdgeInsetsDirectional.only(bottom: 4),
                child: Text(
                  _locale.swapDate,
                  style: TextStyles.textMediumBold,
                ),
              ),
              if (widget.swap.fromToDates!.isNotEmpty)
                FromToDateWidget(
                  fromToDates: widget.swap.swapExtendTime!.isNotEmpty &&
                          (widget.swap.swapExtendTime!.last.extendStatus ==
                                  ExtendStatus.completed ||
                              widget.swap.swapExtendTime!.last.extendStatus ==
                                  ExtendStatus.waitingForSenderPay ||
                              widget.swap.swapExtendTime!.last.extendStatus ==
                                  ExtendStatus.waitingForReceiverPay)
                      ? [
                          FromTo(
                            from: widget.swap.fromToDates!.first.from,
                            id: '',
                            to: widget
                                .swap.swapExtendTime!.last.fromToDates!.to,
                          )
                        ]
                      : widget.swap.fromToDates,
                )
              else
                Text(
                  _locale.notAvailable,
                  style: TextStyles.textSmall.copyWith(
                    color: AppColors.textSubtitleColor,
                  ),
                ),
            ],
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Container(
                margin: const EdgeInsetsDirectional.only(bottom: 6),
                child: Text(
                  _locale.totalDays,
                  style: TextStyles.textMediumBold,
                ),
              ),
              Text(
                widget.swap.swapExtendTime!.isNotEmpty &&
                        (widget.swap.swapExtendTime!.last.extendStatus ==
                                ExtendStatus.completed ||
                            widget.swap.swapExtendTime!.last.extendStatus ==
                                ExtendStatus.waitingForSenderPay ||
                            widget.swap.swapExtendTime!.last.extendStatus ==
                                ExtendStatus.waitingForReceiverPay)
                    ? '${widget.swap.totalDays} ${_locale.day}'
                    : '${widget.swap.swapDays} ${_locale.day}',
                style: TextStyles.textSmall.copyWith(
                  color: AppColors.textSubtitleColor,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: StyleConsts.mediumMargin),
      ],
    );
  }
}

class _SwapCarInfo extends StatelessWidget {
  const _SwapCarInfo({
    Key? key,
    required this.widget,
    required AppLocalizations locale,
  })  : _locale = locale,
        super(key: key);

  final SwappedCarItem widget;
  final AppLocalizations _locale;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsetsDirectional.only(
        start: StyleConsts.mediumMargin,
        end: StyleConsts.mediumMargin,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Container(
            width: 82,
            height: 46,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
              child: CustomImage(
                imageUrl: AppUtil.resizeCarImage(
                  context,
                  widget.swapCarImage!,
                ),
                placeHolder: Image.asset(
                  AppImages.mainPlaceholder,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          const SizedBox(width: StyleConsts.padding),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  _locale.hostCar,
                  style: TextStyles.textMediumBold,
                ),
                const SizedBox(height: 2),
                Text(
                  widget.swapCarName,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  softWrap: true,
                  textWidthBasis: TextWidthBasis.parent,
                  style: TextStyles.textSmall,
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _UserCarInfo extends StatelessWidget {
  const _UserCarInfo({
    Key? key,
    required this.widget,
    required AppLocalizations locale,
  })  : _locale = locale,
        super(key: key);

  final SwappedCarItem widget;
  final AppLocalizations _locale;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsetsDirectional.only(
        top: StyleConsts.mediumMargin,
        start: StyleConsts.mediumMargin,
        end: StyleConsts.mediumMargin,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Container(
            width: 82,
            height: 46,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
              child: CustomImage(
                imageUrl: AppUtil.resizeCarImage(
                  context,
                  widget.yourCarImage!,
                ),
                placeHolder: Image.asset(
                  AppImages.mainPlaceholder,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          const SizedBox(width: StyleConsts.padding),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  _locale.yourCar,
                  style: TextStyles.textMediumBold,
                ),
                const SizedBox(height: 2),
                Text(
                  widget.yourCarName,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  softWrap: true,
                  textWidthBasis: TextWidthBasis.parent,
                  style: TextStyles.textSmall.copyWith(
                    color: AppColors.textSubtitleColor,
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}

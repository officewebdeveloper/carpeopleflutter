import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/car_detail_util.dart';
import '../../../../core/util/time_util.dart';
import '../../../../core/widgets/custom_card.dart';
import '../../../../core/widgets/custom_checkbox.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../../../../core/widgets/custom_drop_down.dart';
import '../../../../core/widgets/custom_footer.dart';
import '../../../../core/widgets/custom_row.dart';
import '../../../../core/widgets/view_on_map.dart';
import '../../../../core/widgets/widget_view.dart';
import '../../../home/domain/entities/car_ad.dart';
import '../../../map/data/models/custom_lat_lng.dart';
import '../../../my_ads/presentation/bloc/my_ads_list_bloc.dart';
import '../../../new_car/presentation/cubit/date_select_radio_cubit.dart';
import '../../../new_car/presentation/widgets/step_header_widget.dart';
import '../bloc/send_swap_request_bloc.dart';
import '../bloc/swap_dates_bloc.dart';
import '../cubit/swap_req_date_cubit.dart';
import 'swap_request_step_one.dart';

class SwapRequestStepOneView
    extends WidgetView<SwapRequestStepOne, SwapRequestStepOneController> {
  const SwapRequestStepOneView(SwapRequestStepOneController state, {Key? key})
      : super(state, key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const StepHeaderWidget(
          step: 1,
          totalSteps: 3,
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.only(bottom: StyleConsts.padding),
            children: [
              SizedBox(
                width: double.infinity,
                child: Column(
                  children: <Widget>[
                    _SwapCarAndDateCard(
                      swapCar: state.swapCar,
                      onSelectedCarChanged: state.onSelectedCarChanged,
                      swapDatesStateHandler: state.swapDatesStateHandler,
                      updateSwapDate: state.updateSwapDate,
                      onUpdateSwapDate: state.onUpdateSwapDate,
                      onSelectSwapDate: state.onSelectSwapDate,
                      updateFromTo: state.updateFromTo,
                      handleDateState: state.handleDateState,
                      dateError: state.dateError,
                    ),
                    if (widget.dateSelectType == DateSelectType.otherDates &&
                        state.newDates != null &&
                        state.newDates!.isNotEmpty)
                      _AvailableDatesCard(
                        locale: state.locale,
                        dates: state.newDates!,
                      ),
                    _SwapTimeAndLocationCard(
                      locale: state.locale,
                      widget: widget,
                    ),
                    if (widget.swapReqStepModel.receiverAd!.user!.rule !=
                            null &&
                        widget.swapReqStepModel.receiverAd!.user!.rule!
                            .isNotEmpty)
                      _SwapRulesCard(
                        locale: state.locale,
                        widget: widget,
                      ),
                    if (widget.swapReqStepModel.receiverAd!.carWashed! ||
                        widget.swapReqStepModel.receiverAd!.fillThank!)
                      _ReturnConditionsCard(
                        locale: state.locale,
                        widget: widget,
                      )
                  ],
                ),
              ),
            ],
          ),
        ),
        BlocListener<SendSwapRequestBloc, SendSwapRequestState>(
          listener: state.sendSwapRequestStateHandler,
          child: CustomFooter(
            onTap: state.onNextTap,
            title: state.locale!.next,
          ),
        )
      ],
    );
  }
}

class _ReturnConditionsCard extends StatelessWidget {
  const _ReturnConditionsCard({
    Key? key,
    required this.locale,
    required this.widget,
  }) : super(key: key);

  final AppLocalizations? locale;
  final SwapRequestStepOne widget;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: StyleConsts.margin),
      child: CustomCard(
        decoration: StyleConsts.universalDecoration,
        width: double.infinity,
        children: [
          Row(
            children: <Widget>[
              const SizedBox(width: StyleConsts.mediumMargin),
              Text(
                locale!.onReturn,
                style: TextStyles.textTitleMediumBold,
              ),
            ],
          ),
          const CustomDivider(
            verticalMargin: VerticalMargin.symmetric(
              margin: StyleConsts.padding,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              if (widget.swapReqStepModel.receiverAd!.carWashed!)
                Row(
                  children: <Widget>[
                    const SizedBox(width: StyleConsts.mediumMargin),
                    CustomCheckBox(
                      squared: true,
                      isChecked:
                          widget.swapReqStepModel.receiverAd!.carWashed ??
                              false,
                      margin: const EdgeInsetsDirectional.only(
                        end: StyleConsts.padding,
                      ),
                      onTap: () {},
                      size: 20.0,
                    ),
                    Text(
                      locale!.carWashed,
                      style: TextStyles.textSmall,
                    ),
                  ],
                ),
              if (widget.swapReqStepModel.receiverAd!.fillThank!)
                Container(
                  margin: const EdgeInsetsDirectional.only(
                    end: 6,
                  ),
                  child: Row(
                    children: <Widget>[
                      if (!widget.swapReqStepModel.receiverAd!.carWashed!)
                        const SizedBox(width: StyleConsts.mediumMargin),
                      CustomCheckBox(
                        squared: true,
                        isChecked:
                            widget.swapReqStepModel.receiverAd!.fillThank ??
                                false,
                        margin: const EdgeInsetsDirectional.only(
                          end: StyleConsts.padding,
                        ),
                        onTap: () {},
                        size: 20.0,
                      ),
                      Text(
                        locale!.fillTheTank,
                        style: TextStyles.textSmall,
                      ),
                      const SizedBox(width: StyleConsts.mediumMargin),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SwapRulesCard extends StatelessWidget {
  const _SwapRulesCard({
    Key? key,
    required this.locale,
    required this.widget,
  }) : super(key: key);

  final AppLocalizations? locale;
  final SwapRequestStepOne widget;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: StyleConsts.margin),
      child: CustomCard(
        decoration: StyleConsts.universalDecoration,
        width: double.infinity,
        children: [
          Row(
            children: <Widget>[
              const SizedBox(width: StyleConsts.mediumMargin),
              Text(
                locale!.hostRules,
                style: TextStyles.textTitleMediumBold,
              ),
            ],
          ),
          const CustomDivider(
            verticalMargin: VerticalMargin.symmetric(
              margin: StyleConsts.padding,
            ),
          ),
          Row(
            children: <Widget>[
              const SizedBox(
                width: StyleConsts.mediumMargin,
              ),
              Expanded(
                child: Text(
                  widget.swapReqStepModel.receiverAd!.user!.rule ?? '',
                  style: TextStyles.textMedium,
                ),
              ),
              const SizedBox(width: StyleConsts.mediumMargin),
            ],
          ),
        ],
      ),
    );
  }
}

class _SwapTimeAndLocationCard extends StatelessWidget {
  const _SwapTimeAndLocationCard({
    Key? key,
    required this.locale,
    required this.widget,
  }) : super(key: key);

  final AppLocalizations? locale;
  final SwapRequestStepOne widget;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: StyleConsts.margin),
      child: CustomCard(
        decoration: StyleConsts.universalDecoration,
        children: [
          Row(
            children: <Widget>[
              const SizedBox(
                width: StyleConsts.mediumMargin,
              ),
              Text(
                locale!.swapTimeAndLocation,
                style: TextStyles.textTitleMediumBold,
              ),
            ],
          ),
          const CustomDivider(
            verticalMargin: VerticalMargin.symmetric(
              margin: StyleConsts.padding,
            ),
          ),
          Row(
            children: <Widget>[
              const SizedBox(width: StyleConsts.mediumMargin),
              Container(
                margin: const EdgeInsetsDirectional.only(
                  bottom: StyleConsts.textMargin,
                ),
                child: Text(
                  locale!.swapTime,
                  style: TextStyles.textMediumBold,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          Row(
            children: <Widget>[
              const SizedBox(
                width: StyleConsts.mediumMargin,
              ),
              Text(
                CarDetailUtil.swapTimeString(
                  locale!,
                  widget.swapReqStepModel.receiverAd!.fromToTime ?? -1,
                ),
                style: TextStyles.textSmall.copyWith(
                  color: AppColors.textSubtitleColor,
                ),
              ),
            ],
          ),
          const CustomDivider(
            verticalMargin: VerticalMargin.symmetric(
              margin: StyleConsts.padding,
            ),
          ),
          Row(
            children: <Widget>[
              const SizedBox(
                width: StyleConsts.mediumMargin,
              ),
              Container(
                margin: const EdgeInsetsDirectional.only(
                  bottom: StyleConsts.textMargin,
                ),
                child: Text(
                  locale!.area,
                  style: TextStyles.textMediumBold,
                ),
              ),
            ],
          ),
          Row(
            children: <Widget>[
              const SizedBox(
                width: StyleConsts.mediumMargin,
              ),
              Text(
                widget.swapReqStepModel.receiverAd!.area != null
                    ? widget.swapReqStepModel.receiverAd!.area!.content!
                    : "N/A",
                style: TextStyles.textSmall.copyWith(
                  color: AppColors.textSubtitleColor,
                ),
              ),
            ],
          ),
          const CustomDivider(
            verticalMargin: VerticalMargin.symmetric(
              margin: StyleConsts.padding,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Row(
                children: <Widget>[
                  const SizedBox(
                    width: StyleConsts.mediumMargin,
                  ),
                  Text(
                    locale!.pickupAndReturnLoc,
                    style: TextStyles.textMediumBold,
                  ),
                ],
              ),
              Row(
                children: [
                  ViewOnMap(
                    latLng: CustomLatLng(
                      widget.swapReqStepModel.receiverAd!.latitude as double?,
                      widget.swapReqStepModel.receiverAd!.longitude as double?,
                    ),
                  ),
                  const SizedBox(width: StyleConsts.mediumMargin),
                ],
              ),
            ],
          ),
          Container(
            margin: const EdgeInsetsDirectional.only(
              top: StyleConsts.textMargin,
              start: StyleConsts.mediumMargin,
              end: StyleConsts.mediumMargin,
            ),
            child: Text(
              widget.swapReqStepModel.receiverAd!.address!,
              style: TextStyles.textSmall.copyWith(
                color: AppColors.textSubtitleColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SwapCarAndDateCard extends StatelessWidget {
  const _SwapCarAndDateCard({
    Key? key,
    required this.swapCar,
    required this.onSelectedCarChanged,
    required this.swapDatesStateHandler,
    required this.updateSwapDate,
    required this.onUpdateSwapDate,
    required this.onSelectSwapDate,
    required this.updateFromTo,
    required this.handleDateState,
    required this.dateError,
  }) : super(key: key);

  final String? swapCar;
  final Function(String value, List<CarAd> myCarAds) onSelectedCarChanged;
  final Function(BuildContext context, SwapDatesState state)
      swapDatesStateHandler;
  final Function(String date) updateSwapDate;
  final VoidCallback onUpdateSwapDate;
  final VoidCallback onSelectSwapDate;
  final Function(FromTo fromTo) updateFromTo;
  final Function(BuildContext context, SwapReqDateState state) handleDateState;
  final bool dateError;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context);

    final List<String> myCars = [];
    List<CarAd> myCarAds = [];
    if (myCars.isNotEmpty) {
      myCars.clear();
      myCars.add(locale!.chooseYourCar);
    }
    final MyAdsListState ssState = BlocProvider.of<MyAdsListBloc>(
      context,
      listen: false,
    ).state;
    if (ssState is MyAdsListLoaded) {
      myCarAds = ssState.myAdsList;
      for (var carAd in ssState.myAdsList) {
        // Add car to dropdown if published
        if (carAd.status == 1) {
          myCars.add('${carAd.car!.brandName}@${carAd.car!.model}@${carAd.id}');
        }
      }
    }

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: StyleConsts.margin),
      child: CustomCard(
        decoration: StyleConsts.universalDecoration,
        children: [
          Container(
            margin: const EdgeInsetsDirectional.only(
              start: StyleConsts.mediumMargin,
            ),
            child: Text(
              locale!.swapCarAndDate,
              style: TextStyles.textTitleMediumBold,
            ),
          ),
          const CustomDivider(
            verticalMargin: VerticalMargin.symmetric(
              margin: StyleConsts.padding,
            ),
          ),
          _FilterItem(
            locale: locale,
            context: context,
            title: locale.myCar,
            value: swapCar ?? locale.chooseYourCar,
            items: myCars,
            onChanged: (value) => onSelectedCarChanged(
              value,
              myCarAds,
            ),
          ),
          BlocConsumer<SwapDatesBloc, SwapDatesState>(
            listener: swapDatesStateHandler,
            builder: (context, state) {
              return BlocConsumer<SwapReqDateCubit, SwapReqDateState>(
                listener: handleDateState,
                builder: (context, state) {
                  if (state is SwapReqDatesLoaded) {
                    updateFromTo(
                      FromTo(
                        from: state.dates['from'],
                        id: null,
                        to: state.dates['to'],
                      ),
                    );
                    updateSwapDate(
                      state.dates['from']!.month == state.dates['to']!.month
                          ? '${state.dates['from']!.day} ${locale.to} ${state.dates['to']!.day} ${TimeUtil.getMonthName(locale, state.dates['to']!.month)}'
                          : '${state.dates['from']!.day} ${TimeUtil.getMonthName(locale, state.dates['from']!.month)} ${locale.to} ${state.dates['to']!.day} ${TimeUtil.getMonthName(locale, state.dates['to']!.month)}',
                    );
                    return Container(
                      margin: const EdgeInsetsDirectional.only(
                        start: StyleConsts.mediumMargin,
                        end: StyleConsts.mediumMargin,
                      ),
                      child: CustomDropDown(
                        title: locale.swapDate,
                        hint: state.dates['from']!.month ==
                                state.dates['to']!.month
                            ? '${state.dates['from']!.day} ${locale.to} ${state.dates['to']!.day} ${TimeUtil.getMonthName(locale, state.dates['to']!.month)}'
                            : '${state.dates['from']!.day} ${TimeUtil.getMonthName(locale, state.dates['from']!.month)} ${locale.to} ${state.dates['to']!.day} ${TimeUtil.getMonthName(locale, state.dates['to']!.month)}',
                        hintColor: AppColors.textTitleColor,
                        onTap: onUpdateSwapDate,
                        setError: dateError,
                      ),
                    );
                  } else {
                    updateSwapDate("");
                    return Container(
                      margin: const EdgeInsetsDirectional.only(
                        start: StyleConsts.mediumMargin,
                        end: StyleConsts.mediumMargin,
                      ),
                      child: CustomDropDown(
                        title: locale.swapDate,
                        hint: locale.swapDateDetail,
                        onTap: onSelectSwapDate,
                        setError: dateError,
                      ),
                    );
                  }
                },
              );
            },
          ),
          if (dateError) const DateError(),
        ],
      ),
    );
  }
}

class DateError extends StatelessWidget {
  const DateError({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: StyleConsts.textMargin),
        CustomRow(
          horizontalMargin: const HorizontalMargin(
            start: StyleConsts.titleMargin + StyleConsts.textMargin,
            end: StyleConsts.mediumMargin,
          ),
          child: Text(
            AppLocalizations.of(context)!.pleaseSelectARangeOfDate,
            style: TextStyles.textSmall.copyWith(color: AppColors.colorRed),
          ),
        ),
      ],
    );
  }
}

class _AvailableDatesCard extends StatelessWidget {
  const _AvailableDatesCard({
    Key? key,
    required this.locale,
    required this.dates,
  }) : super(key: key);

  final AppLocalizations? locale;
  final List<Map<String, DateTime?>> dates;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: StyleConsts.margin),
      child: CustomCard(
        width: double.infinity,
        decoration: StyleConsts.universalDecoration,
        children: [
          Row(
            children: <Widget>[
              const SizedBox(width: StyleConsts.mediumMargin),
              Text(
                locale!.availableDates,
                style: TextStyles.textTitleMediumBold,
              ),
            ],
          ),
          const CustomDivider(
            verticalMargin: VerticalMargin(
              top: StyleConsts.padding,
            ),
          ),
          ListView.builder(
            physics: const NeverScrollableScrollPhysics(),
            itemCount: dates.length,
            shrinkWrap: true,
            itemBuilder: (context, index) => Container(
              decoration: StyleConsts.boxBorder.copyWith(
                  color: index % 2 == 0
                      ? Colors.white
                      : AppColors.greyItemBackground),
              height: 42,
              margin: const EdgeInsetsDirectional.only(
                top: StyleConsts.padding,
                start: StyleConsts.mediumMargin,
                end: StyleConsts.mediumMargin,
              ),
              padding: const EdgeInsetsDirectional.only(
                start: StyleConsts.padding,
              ),
              child: dates[index]['from']!.month == dates[index]['to']!.month
                  ? Row(
                      children: <Widget>[
                        Text(
                          '${dates[index]['from']!.day}',
                          style: TextStyles.textSmallBold,
                        ),
                        Text(
                          ' ${locale!.to} ',
                          style: TextStyles.textSmall.copyWith(
                            color: AppColors.textSubtitleColor,
                          ),
                        ),
                        Text(
                          '${dates[index]['to']!.day} ${TimeUtil.getMonthName(locale!, dates[index]['to']!.month)}',
                          style: TextStyles.textSmallBold,
                        ),
                      ],
                    )
                  : Row(
                      children: <Widget>[
                        Text(
                          '${dates[index]['from']!.day} ${TimeUtil.getMonthName(locale!, dates[index]['from']!.month)}',
                          style: TextStyles.textSmallBold,
                        ),
                        Text(
                          ' ${locale!.to} ',
                          style: TextStyles.textSmall.copyWith(
                            color: AppColors.textSubtitleColor,
                          ),
                        ),
                        Text(
                          '${dates[index]['to']!.day} ${TimeUtil.getMonthName(locale!, dates[index]['to']!.month)}',
                          style: TextStyles.textSmallBold,
                        ),
                      ],
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterItem extends StatelessWidget {
  const _FilterItem({
    Key? key,
    required this.locale,
    required this.context,
    required this.title,
    required this.value,
    required this.items,
    required this.onChanged,
  }) : super(key: key);

  final AppLocalizations? locale;
  final BuildContext context;
  final String title;
  final String? value;
  final List<String> items;
  final Function(String p1)? onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsetsDirectional.only(
        start: StyleConsts.mediumMargin,
        end: StyleConsts.mediumMargin,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            margin: const EdgeInsetsDirectional.only(
              start: StyleConsts.margin,
              bottom: StyleConsts.margin,
            ),
            child: Text(
              title,
              style: TextStyles.textMediumBold,
            ),
          ),
          Container(
            decoration: BoxDecoration(
              color: AppColors.inputBGColor,
              borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
              border: Border.all(
                color: AppColors.borderColor2,
              ),
            ),
            constraints: const BoxConstraints(
              minHeight: StyleConsts.buttonHeight,
            ),
            child: Padding(
              padding: const EdgeInsetsDirectional.only(
                start: StyleConsts.mediumMargin,
                end: StyleConsts.mediumMargin,
                top: StyleConsts.padding,
                bottom: StyleConsts.padding,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  Expanded(
                    child: Text(
                      value != locale!.chooseYourCar
                          ? "${value?.split('@')[0]} ${value?.split('@')[1]}"
                          : locale!.chooseYourCar,
                      style: TextStyles.textSmall.copyWith(
                        color: AppColors.textSubtitleColor,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),
          // CustomDropdownButton(
          //   isDense: true,
          //   theMenuItemsWidth: (MediaQuery.of(context).size.width * 0.90) - 94,
          //   elevation: 8,
          //   hint: Text(
          //     locale!.chooseYourCar,
          //     style: TextStyles.textSmall.copyWith(
          //       color: AppColors.hintInputTextColor,
          //     ),
          //   ),
          //   value: value == locale!.chooseYourCar ? null : value,
          //   items: [
          //     ...items.map((e) {
          //       var itemText = e.split('@');
          //       return DropdownMenuItem(
          //         value: e,
          //         child: Text(
          //           '${itemText[0]} ${itemText[1]}',
          //           style: TextStyles.textSmall,
          //         ),
          //       );
          //     }).toList(),
          //   ],
          //   onChanged: onChanged,
          // ),
        ],
      ),
    );
  }
}

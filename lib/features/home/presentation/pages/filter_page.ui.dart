import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/app_constants/app_icons.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/widgets/adaptive_scaffold.dart';
import '../../../../core/widgets/android_app_bar.dart';
import '../../../../core/widgets/back_button.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../../../../core/widgets/custom_icon.dart';
import '../../../../core/widgets/ios_navigation_bar.dart';
import '../../../../core/widgets/widget_view.dart';
import '../cubit/filter_cubits/filter_availability_date_cubit.dart';
import '../cubit/filter_cubits/filter_car_color_cubit.dart';
import '../cubit/filter_cubits/filter_car_fuel_cubit.dart';
import '../cubit/filter_cubits/filter_car_kilometer_cubit.dart';
import '../cubit/filter_cubits/filter_car_seats_cubit.dart';
import '../cubit/filter_cubits/filter_car_type_cubit.dart';
import '../cubit/filter_cubits/filter_cylinders_cubit.dart';
import '../cubit/filter_cubits/filter_from_date_cubit.dart';
import '../cubit/filter_cubits/filter_to_date_cubit.dart';
import '../cubit/filter_cubits/filter_year_cubit.dart';
import '../cubit/filter_items_cubit.dart';
import '../cubit/temp_filters_cubit.dart';
import '../widgets/filter_item.dart';
import '../widgets/filter_item_widget.dart';
import '../widgets/kilometer_widget.dart';
import '../widgets/reset_filters_button.dart';
import '../widgets/year_widget.dart';
import 'filter_page.dart';

class FilterPageView extends WidgetView<FilterPage, FilterPageController> {
  const FilterPageView(FilterPageController state, {Key? key})
      : super(state, key: key);

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: state.onWillPop,
      child: AdaptiveScaffold(
        appBar: AndroidAppBar(
          title: state.locale.filterPageTitle,
          leading: CustomBackButton(context),
          actions: const [
            ResetFiltersButton(),
          ],
        ),
        cupertinoNavBar: IOSNavigationBar(
          title: state.locale.filterPageTitle,
          leading: CustomBackButton(context),
          trailing: const _IOSTrailing(),
        ),
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: ListView(
                  children: [
                    SizedBox(
                      width: double.infinity,
                      child: Column(
                        children: <Widget>[
                          Container(
                            width: MediaQuery.of(context).size.width,
                            margin: const EdgeInsetsDirectional.only(
                              start: StyleConsts.margin,
                              end: StyleConsts.margin,
                              top: StyleConsts.margin,
                            ),
                            decoration: StyleConsts.universalDecoration,
                            child: Column(
                              children: [
                                _CarDetailTitle(
                                  state: state.isCarDetailsOpen,
                                  onCarDetailTitleTap:
                                      state.onCarDetailTitleTap,
                                ),
                                SizeTransition(
                                  sizeFactor: state.carDetailAnimation,
                                  child: Column(
                                    children: [
                                      const CustomDivider(),
                                      Container(
                                        padding:
                                            const EdgeInsetsDirectional.only(
                                          start: StyleConsts.mediumMargin,
                                          end: StyleConsts.mediumMargin,
                                        ),
                                        child: Column(
                                          children: <Widget>[
                                            BlocBuilder<FilterCarTypeCubit,
                                                String>(
                                              builder: (context, ctState) {
                                                state.updateCarTypeCode(
                                                    ctState, state.locale);
                                                return FilterItemWidget(
                                                  items: state.carTypes!,
                                                  title: state.locale.carType,
                                                  value: ctState,
                                                  onChanged: (value) {
                                                    if (value != null) {
                                                      context
                                                          .read<
                                                              FilterCarTypeCubit>()
                                                          .setSelectedItem(
                                                              value);
                                                    }
                                                  },
                                                );
                                              },
                                            ),
                                            BlocBuilder<FilterCylindersCubit,
                                                String>(
                                              builder: (context, cState) {
                                                state.updateCylindersCode(
                                                    cState, state.locale);
                                                return FilterItemWidget(
                                                  items: state.cylinders!,
                                                  title: state.locale.cylinders,
                                                  value: cState,
                                                  onChanged: (value) {
                                                    if (value != null) {
                                                      context
                                                          .read<
                                                              FilterCylindersCubit>()
                                                          .setSelectedItem(
                                                              value);
                                                    }
                                                  },
                                                );
                                              },
                                            ),
                                            BlocBuilder<FilterCarColorCubit,
                                                String>(
                                              builder: (context, ccState) {
                                                state.updateColorCode(
                                                  ccState,
                                                  state.locale,
                                                );
                                                return FilterItemWidget(
                                                  items: state.carColors!,
                                                  title: state.locale.color,
                                                  value: ccState,
                                                  onChanged: (value) {
                                                    if (value != null) {
                                                      context
                                                          .read<
                                                              FilterCarColorCubit>()
                                                          .setSelectedItem(
                                                              value);
                                                    }
                                                  },
                                                );
                                              },
                                            ),
                                            BlocBuilder<FilterCarSeatsCubit,
                                                String>(
                                              builder: (context, csState) {
                                                state.updateSeatsCode(
                                                    csState, state.locale);
                                                return FilterItemWidget(
                                                  items: state.carSeats!,
                                                  title: state.locale.seats,
                                                  value: csState,
                                                  onChanged: (value) {
                                                    if (value != null) {
                                                      context
                                                          .read<
                                                              FilterCarSeatsCubit>()
                                                          .setSelectedItem(
                                                              value);
                                                    }
                                                  },
                                                );
                                              },
                                            ),
                                            BlocBuilder<FilterCarFuelCubit,
                                                String>(
                                              builder: (context, cfState) {
                                                state.updateFuelCode(
                                                    cfState, state.locale);
                                                return FilterItemWidget(
                                                  items: state.carFuel!,
                                                  title: state.locale.fuel,
                                                  value: cfState,
                                                  onChanged: (value) {
                                                    if (value != null) {
                                                      context
                                                          .read<
                                                              FilterCarFuelCubit>()
                                                          .setSelectedItem(
                                                              value);
                                                    }
                                                  },
                                                );
                                              },
                                            ),
                                            KilometerWidget(
                                              updatedStatus:
                                                  state.updateFiltersList,
                                            ),
                                            YearWidget(
                                              updatedStatus:
                                                  state.updateFiltersList,
                                            ),
                                            const SizedBox(
                                              height: StyleConsts.margin,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                          const SizedBox(height: StyleConsts.mediumMargin),
                          // Container(
                          //   width: MediaQuery.of(context).size.width,
                          //   margin: const EdgeInsets.all(StyleConsts.margin),
                          //   decoration: StyleConsts.universalDecoration,
                          //   child: Column(
                          //     children: [
                          //       state.carDateTitle(
                          //           context, state.locale, state.isDatesOpen),
                          //       SizeTransition(
                          //         sizeFactor: state.dateAnimation,
                          //         child: Column(
                          //           children: [
                          //             const CustomDivider(),
                          //             Container(
                          //               padding: const EdgeInsetsDirectional.only(
                          //                 top: StyleConsts.padding,
                          //                 start: StyleConsts.mediumMargin,
                          //                 end: StyleConsts.mediumMargin,
                          //                 bottom: StyleConsts.mediumMargin,
                          //               ),
                          //               child: Column(
                          //                 children: <Widget>[
                          //                   BlocBuilder<
                          //                       FilterAvailabilityDateCubit,
                          //                       String>(
                          //                     builder: (context, avState) {
                          //                       if (avState ==
                          //                           state.availabilityDates![0]) {
                          //                         state.avaialbilityDateCode =
                          //                             null;
                          //                       } else {
                          //                         if (avState !=
                          //                             state.availabilityDates![
                          //                                 2]) {
                          //                           context
                          //                               .read<
                          //                                   FilterFromDateCubit>()
                          //                               .resetFromDate();
                          //                           context
                          //                               .read<FilterToDateCubit>()
                          //                               .resetToDate();
                          //                         }
                          //                         state.avaialbilityDateCode =
                          //                             CarDetailUtil
                          //                                 .getAvailavlityDatesCode(
                          //                           state.locale,
                          //                           avState,
                          //                         );
                          //                       }
                          //                       return Column(
                          //                         children: [
                          //                           FilterItemWidget(
                          //                             items: state
                          //                                 .availabilityDates!,
                          //                             title: state
                          //                                 .locale.availableDates,
                          //                             value: avState,
                          //                             removeTopMargin: true,
                          //                             onChanged: (value) {
                          //                               context
                          //                                   .read<
                          //                                       FilterAvailabilityDateCubit>()
                          //                                   .setSelectedItem(
                          //                                       value);
                          //                             },
                          //                           ),
                          //                           if (avState ==
                          //                               state.locale
                          //                                   .selectSpecificDates)
                          //                             BlocBuilder<
                          //                                 FilterFromDateCubit,
                          //                                 FilterFromDateState>(
                          //                               builder:
                          //                                   (context, ffState) {
                          //                                 if (ffState
                          //                                     is FilterFromDateLoaded) {
                          //                                   state
                          //                                       .updateFilterFrom(
                          //                                           ffState.date);
                          //                                   return CustomDropDown(
                          //                                     title: state.locale
                          //                                         .availableFrom,
                          //                                     hint:
                          //                                         '${ffState.date!.day} ${TimeUtil.getMonthName(state.locale, ffState.date!.month)}',
                          //                                     hintColor: AppColors
                          //                                         .textSubtitleColor,
                          //                                     onTap: () {
                          //                                       showMaterialModalBottomSheet(
                          //                                         context:
                          //                                             context,
                          //                                         backgroundColor:
                          //                                             Colors
                          //                                                 .transparent,
                          //                                         builder:
                          //                                             (context) =>
                          //                                                 FilterDatePickerBottomSheet(
                          //                                           title: state
                          //                                               .locale
                          //                                               .availableFrom,
                          //                                           dateType: 0,
                          //                                           lastSelectedDate:
                          //                                               ffState
                          //                                                   .date,
                          //                                           time: state
                          //                                               .filterTo,
                          //                                         ),
                          //                                       );
                          //                                     },
                          //                                   );
                          //                                 } else if (ffState
                          //                                     is FilterFromDateReset) {
                          //                                   state
                          //                                       .updateFilterFrom(
                          //                                           null);
                          //                                   return CustomDropDown(
                          //                                     title: state.locale
                          //                                         .availableFrom,
                          //                                     hint: state
                          //                                         .locale.select,
                          //                                     hintColor: AppColors
                          //                                         .hintInputTextColor,
                          //                                     onTap: () {
                          //                                       showMaterialModalBottomSheet(
                          //                                         context:
                          //                                             context,
                          //                                         backgroundColor:
                          //                                             Colors
                          //                                                 .transparent,
                          //                                         builder:
                          //                                             (context) =>
                          //                                                 FilterDatePickerBottomSheet(
                          //                                           title: state
                          //                                               .locale
                          //                                               .availableFrom,
                          //                                           dateType: 0,
                          //                                           time: state
                          //                                               .filterTo,
                          //                                         ),
                          //                                       );
                          //                                     },
                          //                                   );
                          //                                 } else {
                          //                                   return CustomDropDown(
                          //                                     title: state.locale
                          //                                         .availableFrom,
                          //                                     hint: state
                          //                                         .locale.select,
                          //                                     hintColor: AppColors
                          //                                         .hintInputTextColor,
                          //                                     topMargin: 0,
                          //                                     onTap: () {
                          //                                       showMaterialModalBottomSheet(
                          //                                         context:
                          //                                             context,
                          //                                         backgroundColor:
                          //                                             Colors
                          //                                                 .transparent,
                          //                                         builder:
                          //                                             (context) =>
                          //                                                 FilterDatePickerBottomSheet(
                          //                                           title: state
                          //                                               .locale
                          //                                               .availableFrom,
                          //                                           dateType: 0,
                          //                                           time: state
                          //                                               .filterTo,
                          //                                         ),
                          //                                       );
                          //                                     },
                          //                                   );
                          //                                 }
                          //                               },
                          //                             ),
                          //                           if (avState ==
                          //                               state.locale
                          //                                   .selectSpecificDates)
                          //                             BlocBuilder<
                          //                                 FilterToDateCubit,
                          //                                 FilterToDateState>(
                          //                               builder:
                          //                                   (context, ftState) {
                          //                                 if (ftState
                          //                                     is FilterToDateLoaded) {
                          //                                   state.filterTo =
                          //                                       ftState.date;
                          //                                   return CustomDropDown(
                          //                                     title: state.locale
                          //                                         .availableTo,
                          //                                     hint:
                          //                                         '${ftState.date!.day} ${TimeUtil.getMonthName(state.locale, ftState.date!.month)}',
                          //                                     hintColor: AppColors
                          //                                         .textSubtitleColor,
                          //                                     onTap: () {
                          //                                       showMaterialModalBottomSheet(
                          //                                         context:
                          //                                             context,
                          //                                         backgroundColor:
                          //                                             Colors
                          //                                                 .transparent,
                          //                                         builder:
                          //                                             (context) =>
                          //                                                 FilterDatePickerBottomSheet(
                          //                                           title: state
                          //                                               .locale
                          //                                               .availableFrom,
                          //                                           lastSelectedDate:
                          //                                               ftState
                          //                                                   .date,
                          //                                           dateType: 1,
                          //                                           time: state
                          //                                               .filterFrom,
                          //                                         ),
                          //                                       );
                          //                                     },
                          //                                   );
                          //                                 } else if (ftState
                          //                                     is FilterToDateReset) {
                          //                                   state.filterTo = null;
                          //                                   return CustomDropDown(
                          //                                     title: state.locale
                          //                                         .availableTo,
                          //                                     hint: state
                          //                                         .locale.select,
                          //                                     onTap: () {
                          //                                       showMaterialModalBottomSheet(
                          //                                         context:
                          //                                             context,
                          //                                         backgroundColor:
                          //                                             Colors
                          //                                                 .transparent,
                          //                                         builder:
                          //                                             (context) =>
                          //                                                 FilterDatePickerBottomSheet(
                          //                                           title: state
                          //                                               .locale
                          //                                               .availableTo,
                          //                                           dateType: 1,
                          //                                           time: state
                          //                                               .filterFrom,
                          //                                         ),
                          //                                       );
                          //                                     },
                          //                                   );
                          //                                 } else {
                          //                                   return CustomDropDown(
                          //                                     title: state.locale
                          //                                         .availableTo,
                          //                                     hint: state
                          //                                         .locale.select,
                          //                                     onTap: () {
                          //                                       showMaterialModalBottomSheet(
                          //                                         context:
                          //                                             context,
                          //                                         backgroundColor:
                          //                                             Colors
                          //                                                 .transparent,
                          //                                         builder:
                          //                                             (context) =>
                          //                                                 FilterDatePickerBottomSheet(
                          //                                           title: state
                          //                                               .locale
                          //                                               .availableTo,
                          //                                           dateType: 1,
                          //                                           time: state
                          //                                               .filterFrom,
                          //                                         ),
                          //                                       );
                          //                                     },
                          //                                   );
                          //                                 }
                          //                               },
                          //                             )
                          //                         ],
                          //                       );
                          //                     },
                          //                   ),
                          //                 ],
                          //               ),
                          //             ),
                          //           ],
                          //         ),
                          //       ),
                          //     ],
                          //   ),
                          // ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              // ! FILTER BUTTON
              Container(
                width: double.maxFinite,
                decoration: StyleConsts.footerDecoration,
                child: Column(
                  children: [
                    const CustomDivider(),
                    BlocBuilder<TempFiltersCubit, Map<String, dynamic>>(
                      builder: (context, fiState) {
                        if (fiState.isEmpty) {
                          return const SizedBox(height: 12);
                        } else {
                          return Align(
                            alignment: AlignmentDirectional.centerStart,
                            child: Container(
                              height: 30,
                              margin: const EdgeInsetsDirectional.only(
                                top: 12,
                                bottom: 8,
                              ),
                              child: ListView.builder(
                                itemCount: fiState.length,
                                padding: const EdgeInsetsDirectional.only(
                                  start: 12,
                                  end: 12,
                                ),
                                shrinkWrap: true,
                                scrollDirection: Axis.horizontal,
                                itemBuilder: (context, index) {
                                  String key = fiState.keys.elementAt(index);
                                  if (
                                      // key == "earnTo" ||
                                      //   key == "payTo" ||
                                      key == "maximumKilometer" ||
                                          key == "maximumYear") {
                                    return const Offstage();
                                  } else {
                                    return FilterItem(
                                      tagKey: key,
                                      tagValue: fiState[key],
                                      updateFilterList: state.updateFiltersList,
                                    );
                                  }
                                },
                              ),
                            ),
                          );
                        }
                      },
                    ),
                    CustomButton(
                      onTap: state.onFilterTap,
                      title: state.locale.filterPageTitle,
                      width: double.infinity,
                      height: 48,
                      margin: const EdgeInsetsDirectional.only(
                        start: 12,
                        end: 12,
                        bottom: 12,
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class _CarDetailTitle extends StatelessWidget {
  const _CarDetailTitle({
    Key? key,
    required this.state,
    required this.onCarDetailTitleTap,
  }) : super(key: key);

  final bool state;
  final Function(bool state) onCarDetailTitleTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => onCarDetailTitleTap(state),
        borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
        child: Padding(
          padding: const EdgeInsets.all(StyleConsts.mediumMargin),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(
                AppLocalizations.of(context)!.carDetail,
                style: TextStyles.textTitleMediumBold,
              ),
              if (state)
                const CustomIcon(
                  icon: AppIcons.arrowUp,
                  size: 16,
                )
              else
                const CustomIcon(
                  icon: AppIcons.arrowDown,
                  size: 16,
                )
            ],
          ),
        ),
      ),
    );
  }
}

class _IOSTrailing extends StatelessWidget {
  const _IOSTrailing({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    return GestureDetector(
      onTap: () {
        AppUtil.showLoading(context);

        Future.delayed(const Duration(milliseconds: 400), () {
          AppUtil.popLoading(context);
          context
              .read<FilterAvailabilityDateCubit>()
              .setSelectedItem(locale.all);
          context.read<FilterCarTypeCubit>().setSelectedItem(locale.all);
          context.read<FilterCylindersCubit>().setSelectedItem(locale.all);
          context.read<FilterCarColorCubit>().setSelectedItem(locale.all);
          context.read<FilterCarSeatsCubit>().setSelectedItem(locale.all);
          context.read<FilterKilometerCubit>().resetKilometer();
          context.read<FilterYearCubit>().resetYear();
          context.read<FilterCarFuelCubit>().setSelectedItem(locale.all);
          context.read<FilterFromDateCubit>().resetFromDate();
          context.read<FilterToDateCubit>().resetToDate();
          // context.read<FilterCarPriceCubit>().resetItems();
          context.read<FilterItemsCubit>().setFiltersList({});
          Navigator.of(context).pop();
          AppUtil.getAds(context);
        });
      },
      child: Padding(
        padding: const EdgeInsetsDirectional.only(end: 26),
        child: Text(
          locale.resetFilters,
          style: TextStyles.textSmall.copyWith(color: AppColors.accentColor),
        ),
      ),
    );
  }
}

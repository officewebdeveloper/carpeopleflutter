import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:persian_tools/persian_tools.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/car_detail_util.dart';
import '../../../../core/util/time_util.dart';
import '../cubit/filter_cubits/filter_availability_date_cubit.dart';
import '../cubit/filter_cubits/filter_car_color_cubit.dart';
import '../cubit/filter_cubits/filter_car_fuel_cubit.dart';
import '../cubit/filter_cubits/filter_car_kilometer_cubit.dart';
import '../cubit/filter_cubits/filter_car_seats_cubit.dart';
import '../cubit/filter_cubits/filter_car_type_cubit.dart';
import '../cubit/filter_cubits/filter_cylinders_cubit.dart';
import '../cubit/filter_cubits/filter_to_date_cubit.dart';
import '../cubit/filter_cubits/filter_year_cubit.dart';
import '../cubit/temp_filters_cubit.dart';

// ignore: must_be_immutable
class FilterItem extends StatelessWidget {
  final String tagKey;
  final dynamic tagValue;
  final VoidCallback updateFilterList;
  FilterItem({
    Key? key,
    required this.tagKey,
    required this.tagValue,
    required this.updateFilterList,
  }) : super(key: key);

  AppLocalizations? _locale;

  @override
  Widget build(BuildContext context) {
    _locale = AppLocalizations.of(context);
    return Align(
      alignment: Alignment.center,
      child: Container(
        height: 30,
        margin: const EdgeInsetsDirectional.only(end: 4),
        decoration: StyleConsts.defaultDecoration.copyWith(
          borderRadius: BorderRadius.circular(20),
          color: AppColors.accentColor,
        ),
        padding: const EdgeInsetsDirectional.only(
          start: 8,
          end: 8,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              _getTitle(context, tagKey),
              style: TextStyles.textSmall.copyWith(color: Colors.white),
            ),
            const SizedBox(width: 2),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () {
                context.read<TempFiltersCubit>().removeItem(tagKey);
                _removeFilter(context);
              },
              child: const Icon(
                Icons.clear,
                color: Colors.white,
                size: 18,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _removeFilter(BuildContext context) {
    switch (tagKey) {
      case 'type':
        {
          context.read<FilterCarTypeCubit>().setSelectedItem(_locale!.all);
          break;
        }
      case 'cylinders':
        {
          context.read<FilterCylindersCubit>().setSelectedItem(_locale!.all);
          break;
        }
      case 'fuel':
        {
          context.read<FilterCarFuelCubit>().setSelectedItem(_locale!.all);
          break;
        }
      case 'maximumKilometer':
        {
          context.read<FilterKilometerCubit>().resetKMMax();
          updateFilterList();
          break;
        }
      case 'minimumKilometer':
        {
          context.read<FilterKilometerCubit>().resetKMMin();
          context.read<FilterKilometerCubit>().resetKMMax();
          updateFilterList();
          break;
        }
      case 'maximumYear':
        {
          context.read<FilterYearCubit>().resetYearMax();
          updateFilterList();
          break;
        }
      case 'minimumYear':
        {
          context.read<FilterYearCubit>().resetYearMin();
          context.read<FilterYearCubit>().resetYearMax();
          updateFilterList();
          break;
        }
      // case 'earnFrom':
      //   {
      //     context.read<FilterCarPriceCubit>().resetItems();
      //     break;
      //   }
      // case 'earnTo':
      //   {
      //     context.read<FilterCarPriceCubit>().setEarnTo(20);
      //     break;
      //   }
      //case 'payTo':
      // case 'payFrom':
      //   {
      //     context.read<FilterCarPriceCubit>().resetItems();
      //     break;
      //   }
      case 'seats':
        {
          context.read<FilterCarSeatsCubit>().setSelectedItem(_locale!.all);
          break;
        }
      case 'availabilityDate':
        {
          context
              .read<FilterAvailabilityDateCubit>()
              .setSelectedItem(_locale!.all);
          break;
        }
      case 'color':
        {
          context.read<FilterCarColorCubit>().setSelectedItem(_locale!.all);
          break;
        }
      case 'fromToDateReq':
        {
          context.read<FilterToDateCubit>().resetToDate();
          break;
        }
      default:
        break;
    }
  }

  String _getTitle(BuildContext context, String key) {
    switch (key) {
      case 'type':
        return "${_locale!.carType}: ${CarDetailUtil.getCarTypeString(_locale!, tagValue)}";
      case 'cylinders':
        return "${_locale!.cylinders}: ${CarDetailUtil.getCarCylindersString(_locale!, tagValue)}";
      case 'fuel':
        return "${_locale!.fuel}: ${CarDetailUtil.getCarFuelString(_locale!, tagValue)}";
      case 'maximumKilometer':
        return "${_locale!.maxKM}: ${tagValue == '300001' ? "+300,000" : addCommas(tagValue)}";
      case 'minimumKilometer':
        return "${_locale!.kilometer}: ${addCommas(tagValue)} ${_locale!.to} ${context.read<FilterKilometerCubit>().state.max.toString() == '300001' ? "+300,000" : addCommas(context.read<FilterKilometerCubit>().state.max)}";
      case 'maximumYear':
        return "${_locale!.year}: $tagValue ${_locale!.to} ${context.read<FilterYearCubit>().state.max}";
      case 'minimumYear':
        return "${_locale!.year}: $tagValue ${_locale!.to} ${context.read<FilterYearCubit>().state.max}";
      // case 'earnFrom':
      //   return "${_locale!.earn}: ${_locale!.currency} ${addCommas(tagValue)} ${_locale!.to} ${_locale!.currency} ${addCommas(context.read<FilterCarPriceCubit>().state.earnTo)}";
      // case 'earnTo':
      //   return "${_locale!.earn}: ${_locale!.currency} ${addCommas(tagValue)} ${_locale!.to} ${_locale!.currency} ${addCommas(context.read<FilterCarPriceCubit>().state.earnTo)}";
      // case 'payTo':
      //   return "${_locale!.payTo}: ${_locale!.currency} ${addCommas(tagValue)}";
      // case 'payFrom':
      //   {
      //     if (tagValue == 0) {
      //       return "${_locale!.price}: ${_locale!.free}";
      //     } else {
      //       return "${_locale!.pay}: ${_locale!.currency} ${addCommas(tagValue)} ${_locale!.to} ${_locale!.currency} ${addCommas(context.read<FilterCarPriceCubit>().state.payTo)}";
      //     }

      //     // ignore: dead_code
      //     break;
      //   }
      case 'seats':
        return "${_locale!.seats}: ${(tagValue as int) >= 9 ? '+9' : tagValue}";
      case 'availabilityDate':
        return "${_locale!.availableDates}: ${CarDetailUtil.availavlityDatesString(_locale!, tagValue)}";
      case 'color':
        return "${_locale!.color}: ${CarDetailUtil.getCarColorString(_locale!, tagValue)}";
      case 'fromToDateReq':
        {
          Map<String, dynamic> values = tagValue;
          String? from;
          String? to;
          if (values['from'] != null) {
            DateTime fromDate = TimeUtil.parse(values['from']);
            from =
                '${_locale!.from} ${fromDate.day} ${TimeUtil.getMonthName(_locale!, fromDate.month)} ';
          }

          if (values['to'] != null) {
            DateTime toDate = TimeUtil.parse(values['to']);
            to =
                '${_locale!.to} ${toDate.day} ${TimeUtil.getMonthName(_locale!, toDate.month)}';
          }

          return '${from != null ? from.replaceAll("-", "/") : ""}${to != null ? to.replaceAll("-", "/") : ""}';
        }
      default:
        return tagKey;
    }
  }
}

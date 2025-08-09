import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/app_util.dart';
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

class ResetFiltersButton extends StatelessWidget {
  const ResetFiltersButton({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    return GestureDetector(
      onTap: () {
        AppUtil.showLoading(context);

        Future.delayed(const Duration(milliseconds: AppConsts.animationLong),
            () {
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
        child: Center(
          child: Text(
            locale.resetFilters,
            style: TextStyles.textSmall.copyWith(color: AppColors.accentColor),
          ),
        ),
      ),
    );
  }
}

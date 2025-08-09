import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/app_constants/app_images.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/widgets/custom_error_widget.dart';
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

class FilterNoResultWidget extends StatelessWidget {
  const FilterNoResultWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context);
    Map<String, dynamic> filterItems = BlocProvider.of<FilterItemsCubit>(
      context,
      listen: false,
    ).state;
    if (filterItems["availabilityDate"] == null &&
        filterItems["fromToDateReq"] == null &&
        filterItems['type'] == null &&
        filterItems['color'] == null &&
        filterItems['cylinders'] == null &&
        filterItems['fuel'] == null &&
        filterItems['maximumKilometer'] == null &&
        filterItems['maximumYear'] == null &&
        filterItems['minimumKilometer'] == null &&
        filterItems['minimumYear'] == null &&
        filterItems['priceRange'] == null &&
        filterItems['seats'] == null) {
      return Center(
        child: CustomErrorWidget(
          svgImage: AppImages.vectorNoResultFound,
          svgWidth: StyleConsts.noResultFoundVectorSize,
          svgHeight: StyleConsts.noResultFoundVectorSize,
          title: locale!.noResultFound,
          message: locale.noAdsAvailableAtThisMoment,
          firstButtonTitle: locale.tryAgain,
          firstOnTap: () {
            // ! Send request again
            AppUtil.getAds(context);
          },
        ),
      );
    } else {
      return Center(
        child: CustomErrorWidget(
          svgImage: AppImages.vectorNoResultFound,
          svgWidth: StyleConsts.noResultFoundVectorSize,
          svgHeight: StyleConsts.noResultFoundVectorSize,
          title: locale!.noResultFound,
          message: locale.noResultFoundDetail,
          firstButtonTitle: locale.resetFilters,
          firstOnTap: () {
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
            // ! Send request again
            AppUtil.getAds(context);
          },
        ),
      );
    }
  }
}

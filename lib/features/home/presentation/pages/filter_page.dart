import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/app_constants/app_icons.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/util/car_detail_util.dart';
import '../../../../core/widgets/custom_icon.dart';
import '../cubit/filter_cubits/filter_car_kilometer_cubit.dart';
import '../cubit/filter_cubits/filter_year_cubit.dart';
import '../cubit/filter_items_cubit.dart';
import '../cubit/temp_filters_cubit.dart';
import 'filter_page.ui.dart';

class FilterPage extends StatefulWidget {
  static const String routeName = '/filterPage';

  const FilterPage({Key? key}) : super(key: key);

  @override
  State<FilterPage> createState() => FilterPageController();
}

class FilterPageController extends State<FilterPage>
    with TickerProviderStateMixin {
  late AnimationController carDetailController;
  late Animation<double> carDetailAnimation;
  late AnimationController dateController;
  late Animation<double> dateAnimation;

  bool isFilterSet = false;

  late AppLocalizations locale;

  bool isCarDetailsOpen = false;
  bool isDatesOpen = false;

  @override
  void initState() {
    super.initState();
    _initComponent();
  }

  void _initComponent() {
    carDetailController = AnimationController(
      duration: const Duration(milliseconds: 450),
      vsync: this,
      value: 1.0,
    );
    carDetailAnimation = CurvedAnimation(
      parent: carDetailController,
      curve: Curves.linear,
    );

    dateController = AnimationController(
      duration: const Duration(milliseconds: 250),
      vsync: this,
      // value: 1.0,
    );
    dateAnimation = CurvedAnimation(
      parent: dateController,
      curve: Curves.linear,
    );
  }

  @override
  void dispose() {
    carDetailController.dispose();
    dateController.dispose();
    super.dispose();
  }

  int? carTypeCode;
  int? colorCode;
  int? cylindersCode;
  int? fuelCode;
  int? seatsCode;
  int? avaialbilityDateCode;
  DateTime? filterFrom;
  DateTime? filterTo;

  List<String>? carFuel;
  List<String>? carTypes;
  List<String>? availabilityDates;
  List<String>? cylinders;
  List<String>? carColors;
  List<String>? carSeats;

  @override
  Widget build(BuildContext context) {
    _initData(context);
    return FilterPageView(this);
  }

  void _initData(BuildContext context) {
    locale = AppLocalizations.of(context)!;

    if (!isFilterSet) {
      final filters = BlocProvider.of<FilterItemsCubit>(
        context,
        listen: false,
      ).state;
      BlocProvider.of<TempFiltersCubit>(
        context,
        listen: false,
      ).setFiltersList(filters);
      _setFilterRanges(filters);
      isFilterSet = true;
    }

    carTypes = [
      locale.all,
      locale.suvCrossover,
      locale.sedan,
      locale.pickupTruck,
      locale.convertible,
      locale.coupe,
      locale.hatchBack,
      locale.van,
      locale.truck,
      locale.bus,
      locale.other,
    ];

    availabilityDates = [
      locale.all,
      locale.allDays,
      locale.allWeekends,
      locale.selectSpecificDates,
    ];

    cylinders = [
      locale.all,
      '4',
      '6',
      '8',
      '12',
      locale.hybrid,
      locale.noneElectric,
    ];

    carColors = [
      locale.all,
      locale.beige,
      locale.black,
      locale.bLue,
      locale.brown,
      locale.burgundy,
      locale.gold,
      locale.green,
      locale.greySilver,
      locale.orange,
      locale.pink,
      locale.purple,
      locale.red,
      locale.tan,
      locale.teal,
      locale.white,
      locale.yellow,
      locale.otherColor,
    ];

    carSeats = [
      locale.all,
      '1',
      '2',
      '3',
      '4',
      '5',
      '6',
      '7',
      '8',
      '+9',
    ];

    carFuel = [
      locale.all,
      locale.gasoline,
      locale.hybrid,
      locale.diesel,
      locale.electric,
    ];
  }

  void updateFuelCode(String state, AppLocalizations locale) {
    if (state == locale.all) {
      fuelCode = null;
    } else {
      fuelCode = CarDetailUtil.getCarFuelCode(locale, state);
    }
    updateFiltersList();
  }

  void updateSeatsCode(String state, AppLocalizations locale) {
    if (state == locale.all) {
      seatsCode = null;
    } else {
      seatsCode = state == '+9' ? 9 : int.parse(state);
    }
    updateFiltersList();
  }

  void updateColorCode(String state, AppLocalizations locale) {
    if (state == locale.all) {
      colorCode = null;
    } else {
      colorCode = CarDetailUtil.getCarColorCode(locale, state);
    }
    updateFiltersList();
  }

  void updateCylindersCode(String state, AppLocalizations locale) {
    if (state == locale.all) {
      cylindersCode = null;
    } else {
      cylindersCode = CarDetailUtil.getCarCylindersCode(
        locale,
        state,
      );
    }
    updateFiltersList();
  }

  void updateCarTypeCode(String state, AppLocalizations locale) {
    if (state == locale.all) {
      carTypeCode = null;
    } else {
      carTypeCode = CarDetailUtil.getCarTypeCode(locale, state);
    }
    updateFiltersList();
  }

  void onCarDetailTitleTap(bool state) {
    if (state) {
      carDetailController.reverse();
      setState(() {
        isCarDetailsOpen = false;
      });
    } else {
      carDetailController.forward();
      setState(() {
        isCarDetailsOpen = true;
      });
    }
  }

  String _getFilterDate(DateTime date) {
    return '${date.year}-${date.month < 10 ? '0${date.month}' : date.month}-${date.day < 10 ? '0${date.day}' : date.day}';
  }

  Container carDateDivider(bool state) {
    return Container(
      margin: EdgeInsetsDirectional.only(
        bottom: state ? StyleConsts.padding : 0,
      ),
      height: state ? 1 : 0,
      color: AppColors.borderColor,
    );
  }

  Material carDateTitle(
    BuildContext context,
    AppLocalizations locale,
    bool state,
  ) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          if (state) {
            dateController.reverse();
            setState(() {
              isDatesOpen = false;
            });
          } else {
            dateController.forward();
            setState(() {
              isDatesOpen = true;
            });
          }
        },
        borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
        child: Padding(
          padding: const EdgeInsets.all(StyleConsts.mediumMargin),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(
                locale.date,
                style: TextStyles.textMediumBold.copyWith(fontSize: 16),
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

  void onFilterTap() {
    try {
      if (filterTo != null && filterFrom != null) {
        if (filterTo!.isBefore(filterFrom!)) {
          AppUtil.showToast(AppLocalizations.of(context)!.toCannotBeBeforeFrom);
          return;
        }
      }

      context.read<FilterItemsCubit>().setFiltersList(
            context.read<TempFiltersCubit>().state,
          );

      Navigator.of(context).pop();
      AppUtil.getAds(context);
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }

  void updateFilterFrom(DateTime? date) {
    filterFrom = date;
  }

  void updateFiltersList() {
    Map<String, dynamic> filterList = {};

    if (filterFrom != null && filterTo == null) {
      filterList["fromToDateReq"] = {
        "from": _getFilterDate(filterFrom!),
      };
    }

    if (filterTo != null && filterFrom == null) {
      filterList["fromToDateReq"] = {
        "to": _getFilterDate(filterTo!),
      };
    }

    if (filterTo != null && filterFrom != null) {
      filterList["fromToDateReq"] = {
        "from": _getFilterDate(filterFrom!),
        "to": _getFilterDate(filterTo!),
      };
    }

    if (carTypeCode != null) {
      filterList["type"] = carTypeCode;
    }

    if (colorCode != null) {
      filterList["color"] = colorCode;
    }

    if (cylindersCode != null) {
      filterList["cylinders"] = cylindersCode;
    }

    if (fuelCode != null) {
      filterList["fuel"] = fuelCode;
    }

    if (context.read<FilterKilometerCubit>().state.max != 300001 ||
        context.read<FilterKilometerCubit>().state.min != 0) {
      filterList["maximumKilometer"] =
          context.read<FilterKilometerCubit>().state.max;
      filterList["minimumKilometer"] =
          context.read<FilterKilometerCubit>().state.min;
    }

    if (context.read<FilterYearCubit>().state.max != DateTime.now().year + 1 ||
        context.read<FilterYearCubit>().state.min != 1980) {
      filterList["maximumYear"] = context.read<FilterYearCubit>().state.max;

      filterList["minimumYear"] = context.read<FilterYearCubit>().state.min;
    }

    // if (context.read<FilterCarPriceCubit>().state.priceType ==
    //     PriceType.earn) {
    //   filterList["earnFrom"] =
    //       context.read<FilterCarPriceCubit>().state.earnFrom;
    //   filterList["earnTo"] = context.read<FilterCarPriceCubit>().state.earnTo;
    // }

    // if (context.read<FilterCarPriceCubit>().state.priceType ==
    //     PriceType.pay) {
    //   filterList["payFrom"] =
    //       context.read<FilterCarPriceCubit>().state.payFrom;
    //   filterList["payTo"] = context.read<FilterCarPriceCubit>().state.payTo;
    // }

    // if (context.read<FilterCarPriceCubit>().state.priceType ==
    //     PriceType.free) {
    //   filterList["payFrom"] = 0;
    //   filterList["payTo"] = 0;
    // }

    if (seatsCode != null) {
      filterList["seats"] = seatsCode;
    }

    if (avaialbilityDateCode != null) {
      filterList["availabilityDate"] = avaialbilityDateCode;
    }

    context.read<TempFiltersCubit>().setFiltersList(filterList);
  }

  Future<bool> onWillPop() async {
    final tempFilters = context.read<TempFiltersCubit>().state;
    final filters = context.read<FilterItemsCubit>().state;
    if (!(const DeepCollectionEquality().equals(tempFilters, filters))) {
      onFilterTap();
    }

    return true;
  }

  void _setFilterRanges(Map<String, dynamic> filters) {
    if (filters['minimumYear'] != null) {
      context.read<FilterYearCubit>().setYearMin(filters['minimumYear']);
    }

    if (filters['maximumYear'] != null) {
      context.read<FilterYearCubit>().setYearMax(filters['maximumYear']);
    }

    if (filters['minimumKilometer'] != null) {
      context
          .read<FilterKilometerCubit>()
          .setKilometerMin(filters['minimumKilometer']);
    }

    if (filters['maximumKilometer'] != null) {
      context
          .read<FilterKilometerCubit>()
          .setKilometerMax(filters['maximumKilometer']);
    }
  }
}

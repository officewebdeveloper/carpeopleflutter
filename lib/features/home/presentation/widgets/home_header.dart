import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/app_constants/app_icons.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/app_util.dart';
import '../cubit/car_sort_by_cubit.dart';
import '../cubit/filter_items_cubit.dart';

class FilterAndSortHeader extends StatelessWidget {
  const FilterAndSortHeader({
    Key? key,
    required this.goToFiltersPage,
    required this.onSortButtonTap,
  }) : super(key: key);

  final VoidCallback goToFiltersPage;
  final VoidCallback onSortButtonTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsetsDirectional.only(
        top: 1,
      ),
      elevation: 0,
      shadowColor: Colors.transparent,
      clipBehavior: Clip.hardEdge,
      shape: const RoundedRectangleBorder(),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: <Widget>[
              _FiltersButton(goToFiltersPage: goToFiltersPage),
              Container(
                width: 1,
                height: 28,
                color: AppColors.dividerColor,
              ),
              _SortDialogButton(onSortButtonTap: onSortButtonTap)
            ],
          ),
          Container(
            color: AppColors.dividerColor,
            height: 1,
          )
        ],
      ),
    );
  }
}

class _FiltersButton extends StatelessWidget {
  const _FiltersButton({
    Key? key,
    required this.goToFiltersPage,
  }) : super(key: key);

  final VoidCallback goToFiltersPage;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        overlayColor: MaterialStateProperty.resolveWith(
            (states) => AppColors.borderColor),
        onTap: goToFiltersPage,
        child: SizedBox(
          height: kIsIOS ? StyleConsts.iosTabHeight : StyleConsts.buttonHeight,
          child: BlocBuilder<FilterItemsCubit, Map<String, dynamic>>(
            builder: (context, state) {
              return Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      Image.asset(
                        AppIcons.filterPNG,
                        width: 16,
                        height: 16,
                        color: AppColors.textTitleColor,
                        fit: BoxFit.cover,
                      ),
                      if (state.isNotEmpty)
                        Positioned.directional(
                          textDirection: TextDirection.ltr,
                          top: 0,
                          start: 0,
                          child: Container(
                            height: 5,
                            width: 5,
                            decoration: const BoxDecoration(
                              color: AppColors.accentColor,
                              shape: BoxShape.circle,
                            ),
                          ),
                        )
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      if (state.isNotEmpty)
                        Container(
                          alignment: Alignment.center,
                          height: kIsIOS
                              ? StyleConsts.iosTabHeight
                              : StyleConsts.buttonHeight,
                          margin: const EdgeInsetsDirectional.only(
                            start: 8,
                            end: 4,
                          ),
                          child: Text(
                            AppUtil.getFiltersCount(state).toString(),
                            style: TextStyles.textSmallBold.copyWith(
                              color: const Color(0xff2F303A),
                            ),
                          ),
                        ),
                      Container(
                        height: kIsIOS
                            ? StyleConsts.iosTabHeight
                            : StyleConsts.buttonHeight,
                        alignment: Alignment.center,
                        margin: EdgeInsetsDirectional.only(
                          start: state.isEmpty ? 16 : 0,
                        ),
                        child: Text(
                          state.isEmpty || AppUtil.getFiltersCount(state) == 1
                              ? AppLocalizations.of(context)!.filterPageTitle
                              : AppLocalizations.of(context)!.filters,
                          style: TextStyles.textSmallBold,
                        ),
                      ),
                    ],
                  )
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _SortDialogButton extends StatelessWidget {
  const _SortDialogButton({
    Key? key,
    required this.onSortButtonTap,
  }) : super(key: key);

  final VoidCallback onSortButtonTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onSortButtonTap,
        child: SizedBox(
          height: kIsIOS ? StyleConsts.iosTabHeight : StyleConsts.buttonHeight,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              BlocBuilder<CarSortByCubit, CarSortBy>(
                builder: (context, state) {
                  if (state == CarSortBy.newlyAdded) {
                    return Image.asset(
                      AppIcons.sortPNG,
                      width: 16,
                      height: 16,
                      fit: BoxFit.cover,
                      color: AppColors.textTitleColor,
                    );
                  } else {
                    return Stack(
                      children: [
                        Image.asset(
                          AppIcons.sortPNG,
                          width: 16,
                          height: 16,
                          fit: BoxFit.cover,
                          color: AppColors.textTitleColor,
                        ),
                        PositionedDirectional(
                          top: 0.5,
                          start: 1.7,
                          child: Container(
                            decoration: const BoxDecoration(
                              color: AppColors.accentColor,
                              shape: BoxShape.circle,
                            ),
                            width: 5,
                            height: 5,
                          ),
                        )
                      ],
                    );
                  }
                },
              ),
              Container(
                margin: const EdgeInsetsDirectional.only(start: 16),
                child: Text(
                  AppLocalizations.of(context)!.sortTitle,
                  style: TextStyles.textSmallBold,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

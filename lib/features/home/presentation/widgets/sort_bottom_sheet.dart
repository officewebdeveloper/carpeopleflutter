import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/widgets/custom_bottom_sheet.dart';
import '../../../../core/widgets/custom_checkbox.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../cubit/car_sort_by_cubit.dart';

class SortBottomSheet extends StatelessWidget {
  const SortBottomSheet({
    Key? key,
    required this.getAds,
  }) : super(key: key);

  final VoidCallback getAds;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    return CustomBottomSheet(
      children: [
        const SizedBox(height: StyleConsts.padding),
        Row(
          children: [
            const SizedBox(width: StyleConsts.mediumMargin),
            Text(
              locale.sortTitle,
              style: TextStyles.textTitleMediumBold,
            ),
          ],
        ),
        const CustomDivider(
          verticalMargin: VerticalMargin(top: StyleConsts.mediumMargin),
        ),
        BlocBuilder<CarSortByCubit, CarSortBy>(
          builder: (context, state) {
            return Column(
              children: <Widget>[
                Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () {
                      context
                          .read<CarSortByCubit>()
                          .setSelectedItem(CarSortBy.newlyAdded);

                      Navigator.of(context).pop();
                      getAds();
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: <Widget>[
                          CustomCheckBox(
                            size: 18,
                            isChecked: state == CarSortBy.newlyAdded,
                            margin: const EdgeInsetsDirectional.only(
                              end: StyleConsts.padding,
                            ),
                            onTap: () {
                              context
                                  .read<CarSortByCubit>()
                                  .setSelectedItem(CarSortBy.newlyAdded);

                              Navigator.of(context).pop();
                              getAds();
                            },
                          ),
                          Text(
                            locale.sortLatesCars,
                            style: TextStyles.textSmall,
                          )
                        ],
                      ),
                    ),
                  ),
                ),
                const CustomDivider(),
                Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () {
                      context
                          .read<CarSortByCubit>()
                          .setSelectedItem(CarSortBy.lowerPrice);

                      Navigator.of(context).pop();
                      getAds();
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: <Widget>[
                          CustomCheckBox(
                            size: 18,
                            isChecked: state == CarSortBy.lowerPrice,
                            margin: const EdgeInsetsDirectional.only(
                              end: StyleConsts.padding,
                            ),
                            onTap: () {
                              context
                                  .read<CarSortByCubit>()
                                  .setSelectedItem(CarSortBy.lowerPrice);

                              Navigator.of(context).pop();
                              getAds();
                            },
                          ),
                          Text(
                            locale.sortLowerPrice,
                            style: TextStyles.textSmall,
                          )
                        ],
                      ),
                    ),
                  ),
                ),
                const CustomDivider(),
                Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius:
                        BorderRadius.circular(StyleConsts.borderRadius),
                    onTap: () {
                      context
                          .read<CarSortByCubit>()
                          .setSelectedItem(CarSortBy.higherPrice);

                      Navigator.of(context).pop();
                      getAds();
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: <Widget>[
                          CustomCheckBox(
                            size: 18,
                            isChecked: state == CarSortBy.higherPrice,
                            margin: const EdgeInsetsDirectional.only(
                              end: StyleConsts.padding,
                            ),
                            onTap: () {
                              context
                                  .read<CarSortByCubit>()
                                  .setSelectedItem(CarSortBy.higherPrice);

                              Navigator.of(context).pop();
                              getAds();
                            },
                          ),
                          Text(
                            locale.sortHighierPrice,
                            style: TextStyles.textSmall,
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        )
      ],
    );
  }
}

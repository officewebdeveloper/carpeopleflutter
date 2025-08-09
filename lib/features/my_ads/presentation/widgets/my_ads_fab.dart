import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../new_car/presentation/bloc/new_add_blocs/start_ad_bloc.dart';
import '../bloc/my_ads_list_bloc.dart';

class MyAdsFAB extends StatelessWidget {
  const MyAdsFAB({
    Key? key,
    required this.onStartAdTap,
    required this.fabStartAdHandler,
  }) : super(key: key);

  final VoidCallback onStartAdTap;
  final Function(BuildContext context, StartAdState state) fabStartAdHandler;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MyAdsListBloc, MyAdsListState>(
      builder: (context, myAdsState) {
        if (myAdsState is MyAdsListLoaded) {
          return myAdsState.myAdsList.isNotEmpty
              ? BlocListener<StartAdBloc, StartAdState>(
                  listener: fabStartAdHandler,
                  child: FloatingActionButton.extended(
                    backgroundColor: AppColors.accentColor,
                    elevation: 2,
                    onPressed: onStartAdTap,
                    label: Container(
                      margin: const EdgeInsets.only(top: 2),
                      child: Text(
                        AppLocalizations.of(context)!.placeAnAdd,
                        style: TextStyles.textSmallBold.copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ),
                    icon: const Icon(
                      Icons.add,
                      color: Colors.white,
                    ),
                  ),
                )
              : const Offstage();
        } else {
          return const Offstage();
        }
      },
    );
  }
}

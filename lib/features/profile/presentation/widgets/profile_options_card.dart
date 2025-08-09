import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/app_constants/app_icons.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../payment/presentation/bloc/cards_bloc.dart';
import '../../../payment/presentation/pages/my_cards_page.dart';
import '../../../settings/presentation/pages/settings_page.dart';
import '../pages/bookmarked_cars_page.dart';
import '../pages/edit_profile_page.dart';
import '../pages/swapped_cars_page.dart';
import 'profile_menu_item.dart';

class ProfileOptionsCard extends StatelessWidget {
  const ProfileOptionsCard({
    Key? key,
    required this.locale,
  }) : super(key: key);

  final AppLocalizations? locale;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsetsDirectional.only(
        top: StyleConsts.margin,
        bottom: 22,
        start: StyleConsts.margin,
        end: StyleConsts.margin,
      ),
      decoration: StyleConsts.universalDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ProfileMenuItem(
            title: locale!.editProfile,
            icon: AppIcons.edit,
            onTap: () {
              Navigator.of(context).pushNamed(EditProfilePage.routeName);
            },
            isFirstItem: true,
          ),
          // ProfileMenuItem(
          //   title: locale!.withdraw,
          //   icon: AppIcons.dollar,
          //   onTap: () {
          //     Navigator.of(context).pushNamed(WithdrawPage.routeName);
          //   },
          // ),
          ProfileMenuItem(
            title: locale!.bookMarkedCars,
            icon: AppIcons.bookmarks,
            onTap: () {
              Navigator.of(context).pushNamed(BookmarkedCarsPage.routeName);
            },
          ),
          ProfileMenuItem(
            title: locale!.swappedCars,
            icon: AppIcons.swap,
            onTap: () {
              Navigator.of(context).pushNamed(SwappedCarsPage.routeName);
            },
          ),
          ProfileMenuItem(
            title: locale!.myCards,
            icon: AppIcons.creditCard,
            onTap: () {
              BlocProvider.of<CardsBloc>(
                context,
                listen: false,
              ).add(ResetCardsEvent());
              Navigator.of(context).pushNamed(MyCardsPage.routeName);
            },
          ),
          ProfileMenuItem(
            title: locale!.setting,
            icon: AppIcons.settings,
            isLastItem: true,
            hasDivider: false,
            onTap: () {
              Navigator.of(context).pushNamed(SettingsPage.routeName);
            },
          ),
        ],
      ),
    );
  }
}

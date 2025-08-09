import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';

class WithdrawTabBar extends StatelessWidget {
  const WithdrawTabBar({
    Key? key,
    required TabController? tabController,
    required this.locale,
  })  : _tabController = tabController,
        super(key: key);

  final TabController? _tabController;
  final AppLocalizations locale;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: kIsIOS ? StyleConsts.iosTabHeight : StyleConsts.buttonHeight,
      child: Card(
        elevation: 0,
        shadowColor: kIsIOS ? Colors.black : AppColors.shadowColor,
        margin: EdgeInsets.zero,
        child: Container(
          decoration: const BoxDecoration(
            border: Border(
              bottom: BorderSide(color: AppColors.borderColor),
            ),
          ),
          child: TabBar(
            controller: _tabController,
            indicatorColor: AppColors.accentColor,
            labelColor: AppColors.accentColor,
            unselectedLabelColor: AppColors.textSubtitleColor,
            labelStyle: TextStyles.textMediumBold
                .copyWith(color: AppColors.accentColor),
            unselectedLabelStyle: TextStyles.textMedium.copyWith(
              color: AppColors.textSubtitleColor,
            ),
            tabs: [
              Tab(
                child: Text(
                  locale.request,
                ),
              ),
              Tab(
                child: Text(
                  locale.history,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

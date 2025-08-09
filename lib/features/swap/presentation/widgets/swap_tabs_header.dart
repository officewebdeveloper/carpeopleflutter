import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';

class SwapTabsHeader extends StatelessWidget {
  const SwapTabsHeader({
    Key? key,
    required this.tabController,
    required this.locale,
  }) : super(key: key);

  final TabController? tabController;
  final AppLocalizations locale;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: kIsIOS ? StyleConsts.iosTabHeight : StyleConsts.buttonHeight,
      child: Card(
        elevation: 0,
        shadowColor: kIsIOS ? Colors.black : AppColors.shadowColor,
        margin: const EdgeInsets.all(0),
        child: Container(
          decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: AppColors.borderColor))),
          child: TabBar(
            controller: tabController,
            indicatorPadding: EdgeInsets.zero,
            indicatorSize: TabBarIndicatorSize.tab,
            indicatorColor: AppColors.accentColor,
            labelColor: AppColors.accentColor,
            unselectedLabelColor: AppColors.textSubtitleColor,
            labelPadding: EdgeInsets.zero,
            labelStyle: TextStyles.textMediumBold
                .copyWith(color: AppColors.accentColor),
            unselectedLabelStyle: TextStyles.textMedium
                .copyWith(color: AppColors.textSubtitleColor),
            tabs: [
              Tab(
                iconMargin: EdgeInsets.zero,
                child: Text(
                  locale.requests,
                ),
              ),
              Tab(
                iconMargin: EdgeInsets.zero,
                child: Text(
                  locale.mySwaps,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
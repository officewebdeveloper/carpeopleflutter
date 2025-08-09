import 'package:flutter/material.dart';
import 'package:swappy/core/widgets/empty_icon.dart';

import '../../../../core/app_constants/app_icons.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/widgets/adaptive_scaffold.dart';
import '../../../../core/widgets/android_app_bar.dart';
import '../../../../core/widgets/back_button.dart';
import '../../../../core/widgets/ios_navigation_bar.dart';
import '../../../../core/widgets/widget_view.dart';
import '../../../profile/presentation/widgets/profile_user_info_card.dart';
import '../widgets/setting_menu_item.dart';
import '../widgets/settings_card.dart';
import 'settings_page.dart';

class SettingsPageView
    extends WidgetView<SettingsPage, SettingsPageController> {
  const SettingsPageView(SettingsPageController state, {Key? key})
      : super(state, key: key);

  @override
  Widget build(BuildContext context) {
    return AdaptiveScaffold(
      appBar: AndroidAppBar(
        title: state.locale!.setting,
        leading: CustomBackButton(context),
        actions: [
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onDoubleTap: state.changeUrl,
            child: const EmptyIcon(),
          )
        ],
      ),
      cupertinoNavBar: IOSNavigationBar(
        title: state.locale!.setting,
        leading: CustomBackButton(context),
        trailing: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onDoubleTap: state.changeUrl,
          child: const EmptyIcon(),
        ),
      ),
      body: ListView(
        children: [
          Container(
            alignment: Alignment.center,
            child: Column(
              children: <Widget>[
                ProfileUserInfoCard(
                  controller: state.controller!,
                  userInfoStateHandler: state.userInfoStateHandler,
                  onEditProfileImageTap: state.onEditProfileImageTap,
                  userImageStateHandler: state.userImageStateHandler,
                  profileImageStateHandler: state.profileImageStateHandler,
                  updateProfileImage: state.updateProfileImage,
                  previewProfile: null,
                ),
                // SettingWalletBalanceCard(
                //   locale: state.locale,
                //   controller: state.controller!,
                //   goToWithdrawPage: state.goToWithdrawPage,
                // ),
                SettingsCard(
                  items: [
                    SettingMenuItem(
                      title: state.locale!.language,
                      icon: AppIcons.langauge,
                      onTap: state.onLanguageTap,
                      hasDivider: false,
                      singleItem: true,
                    ),
                  ],
                ),
                SettingsCard(
                  items: [
                    SettingMenuItem(
                      title: state.locale!.support,
                      icon: AppIcons.messages,
                      onTap: state.goToSupportPage,
                      isFirstItem: true,
                    ),
                    SettingMenuItem(
                      title: state.locale!.carCategories,
                      icon: AppIcons.car,
                      onTap: state.goToCarClassesPage,
                    ),
                    SettingMenuItem(
                      title: state.locale!.faq,
                      icon: AppIcons.help,
                      onTap: state.goToFaqPage,
                    ),
                    SettingMenuItem(
                      title: state.locale!.privacyPolicy,
                      icon: AppIcons.cloudLock,
                      onTap: state.goToPrivacyPolicyPage,
                    ),
                    SettingMenuItem(
                      title: state.locale!.termsAndConditions,
                      icon: AppIcons.bookCloseBookmarks,
                      onTap: state.goToTermsPage,
                      hasDivider: false,
                      isLastItem: true,
                    ),
                  ],
                ),
                SettingsCard(
                  items: [
                    SettingMenuItem(
                      title: state.locale!.signOut,
                      icon: AppIcons.logout,
                      onTap: state.onSignOutTap,
                      hasDivider: false,
                      singleItem: true,
                      iconColor: AppColors.colorRed,
                      titleColor: AppColors.colorRed,
                      showArrow: false,
                    ),
                  ],
                ),
                const SizedBox(height: 24)
              ],
            ),
          ),
        ],
      ),
    );
  }
}

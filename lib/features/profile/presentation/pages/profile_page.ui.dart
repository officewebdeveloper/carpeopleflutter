import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/app_constants/app_images.dart';
import '../../../../core/util/firebase_util.dart';
import '../../../../core/widgets/adaptive_scaffold.dart';
import '../../../../core/widgets/android_app_bar.dart';
import '../../../../core/widgets/custom_error_widget.dart';
import '../../../../core/widgets/custom_refreshable_list.dart';
import '../../../../core/widgets/empty_icon.dart';
import '../../../../core/widgets/ios_navigation_bar.dart';
import '../../../../core/widgets/widget_view.dart';
import '../cubit/update_profile_cubit.dart';
import '../widgets/profile_options_card.dart';
import '../widgets/profile_user_info_card.dart';
import 'profile_page.dart';

class ProfilePageView extends WidgetView<ProfilePage, ProfilePageController> {
  const ProfilePageView(ProfilePageController state, {Key? key})
      : super(state, key: key);

  @override
  Widget build(BuildContext context) {
    return AdaptiveScaffold(
      appBar: AndroidAppBar(
        title: state.locale!.profileTitle,
        leading: const EmptyIcon(),
      ),
      cupertinoNavBar: IOSNavigationBar(
        title: state.locale!.profileTitle,
        leading: const EmptyIcon(),
        heroTag: "ProfilePage",
      ),
      body: FirebaseUtil.isLoggedIn()
          ? CustomRefreshableList(
              onRefresh: () async => state.refreshUser(context),
              children: [
                Container(
                  alignment: Alignment.center,
                  child: Column(
                    children: <Widget>[
                      BlocBuilder<UpdateProfileCubit, bool>(
                        builder: (context, updateUserProfile) {
                          state.refreshUser(context);
                          return Column(
                            children: <Widget>[
                              ProfileUserInfoCard(
                                controller: state.controller!,
                                userInfoStateHandler:
                                    state.userInfoStateHandler,
                                onEditProfileImageTap:
                                    state.onEditProfileImageTap,
                                userImageStateHandler:
                                    state.userImageStateHandler,
                                profileImageStateHandler:
                                    state.profileImageStateHandler,
                                updateProfileImage: state.updateProfileImage,
                                previewProfile: state.previewProfile,
                              ),
                              // ProfileWalletBalanceCard(
                              //   locale: state.locale,
                              //   controller: state.controller,
                              //   goToWithdrawPage: state.goToWithdrawPage,
                              // ),
                            ],
                          );
                        },
                      ),
                      ProfileOptionsCard(
                        locale: state.locale,
                      ),
                    ],
                  ),
                ),
              ],
            )
          : CustomErrorWidget(
              svgImage: AppImages.vectorLogin,
              svgWidth: 164,
              svgHeight: 164,
              title: state.locale!.loginToYourAccount,
              message: state.locale!.toAccessThisPageYouMustLoginOrSignup,
              firstButtonTitle: state.locale!.loginOrSignup,
              firstOnTap: state.onLoginTap,
            ),
    );
  }
}

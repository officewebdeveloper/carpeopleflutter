import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/widgets/adaptive_scaffold.dart';
import '../../../../core/widgets/android_app_bar.dart';
import '../../../../core/widgets/back_button.dart';
import '../../../../core/widgets/custom_footer.dart';
import '../../../../core/widgets/custom_loading_widget.dart';
import '../../../../core/widgets/http_error_widget.dart';
import '../../../../core/widgets/ios_navigation_bar.dart';
import '../../../../core/widgets/widget_view.dart';
import '../bloc/other_user_info_bloc.dart';
import '../bloc/user_ads_list_bloc.dart';
import '../widgets/view_user_cars_card.dart';
import '../widgets/view_user_comments_card.dart';
import '../widgets/view_user_info_card.dart';
import 'chat_profile_page.dart';
import 'view_profile_page.ui.dart';

class ChatProfilePageView
    extends WidgetView<ChatProfilePage, ChatProfilePageController> {
  const ChatProfilePageView(ChatProfilePageController state, {Key? key})
      : super(state, key: key);

  @override
  Widget build(BuildContext context) {
    return AdaptiveScaffold(
      appBar: null,
      cupertinoNavBar: null,
      body: SafeArea(
        child: BlocBuilder<OtherUserInfoBloc, OtherUserInfoState>(
          builder: (context, otherUserState) {
            if (otherUserState is OtherUserInfoLoading) {
              return const SizedBox(
                width: double.infinity,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    CircularProgressIndicator(
                      color: AppColors.accentColor,
                      valueColor:
                          AlwaysStoppedAnimation<Color>(AppColors.accentColor),
                    ),
                  ],
                ),
              );
            } else if (otherUserState is OtherUserInfoLoaded) {
              state.updateUser(otherUserState);
              return Column(
                children: [
                  kIsIOS
                      ? IOSNavigationBar(
                          title:
                              state.user!.fullName ?? state.locale!.viewProfile,
                          leading: CustomBackButton(context),
                        )
                      : AndroidAppBar(
                          title:
                              state.user!.fullName ?? state.locale!.viewProfile,
                          leading: CustomBackButton(context),
                        ),
                  Expanded(
                    child: BlocBuilder<UserAdsListBloc, UserAdsListState>(
                      builder: (context, userAdsState) {
                        if (userAdsState is UserAdsListLoading) {
                          return const CustomLoadingWidget(pop: true);
                        } else if (userAdsState is UserAdsListLoaded) {
                          return ListView(
                            physics: const AlwaysScrollableScrollPhysics(),
                            children: [
                              ViewUserInfoCard(
                                user: state.user,
                              ),
                              ViewUserCarsCard(
                                adsList: userAdsState.myAdsList ?? [],
                              ),
                              if (state.user!.iAmOnSwappyFor != null &&
                                  state.user!.iAmOnSwappyFor!.isNotEmpty)
                                ViewUserExtraInfoCard(
                                  title: state.locale!.iAmOnSwappyFor,
                                  detail: state.user!.iAmOnSwappyFor,
                                ),
                              if (state.user!.favoriteCars != null &&
                                  state.user!.favoriteCars!.isNotEmpty)
                                ViewUserExtraInfoCard(
                                  title: state.locale!.favoriteCars,
                                  detail: state.user!.favoriteCars,
                                ),
                              if (state.user!.rule != null &&
                                  state.user!.rule!.isNotEmpty)
                                ViewUserExtraInfoCard(
                                  title: state.locale!.swapRules,
                                  detail: state.user!.rule,
                                ),
                              ViewUserCommentsCard(
                                locale: state.locale,
                                userId: state.user!.id ?? "",
                                comments: userAdsState.comments,
                              ),
                              const SizedBox(height: 32),
                            ],
                          );
                        } else if (userAdsState is UserAdsListError) {
                          return HttpErrorWidget(
                            failure: userAdsState.failure,
                            onRetry: state.onRetryAds,
                          );
                        } else {
                          return const Offstage();
                        }
                      },
                    ),
                  ),
                  if (!state.user!.callAllowed!)
                    CustomFooter(
                      onTap: state.onCallTap,
                      title: state.locale!.call,
                      buttonColor: AppColors.greenColor,
                    )
                ],
              );
            } else if (otherUserState is OtherUserInfoError) {
              return HttpErrorWidget(
                failure: otherUserState.failure,
                onRetry: state.onRetry,
              );
            } else {
              return const Offstage();
            }
          },
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/app_constants/app_icons.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../../../core/widgets/adaptive_scaffold.dart';
import '../../../../core/widgets/android_app_bar.dart';
import '../../../../core/widgets/back_button.dart';
import '../../../../core/widgets/custom_icon.dart';
import '../../../../core/widgets/custom_loading_widget.dart';
import '../../../../core/widgets/http_error_widget.dart';
import '../../../../core/widgets/ios_navigation_bar.dart';
import '../../../../core/widgets/widget_view.dart';
import '../bloc/other_user_info_bloc.dart';
import '../bloc/user_ads_list_bloc.dart';
import '../widgets/view_user_cars_card.dart';
import '../widgets/view_user_comments_card.dart';
import '../widgets/view_user_footer.dart';
import '../widgets/view_user_info_card.dart';
import 'view_profile_page.dart';

class ViewProfilePageView
    extends WidgetView<ViewProfilePage, ViewProfilePageController> {
  const ViewProfilePageView(ViewProfilePageController state, {Key? key})
      : super(state, key: key);

  @override
  Widget build(BuildContext context) {
    return AdaptiveScaffold(
      appBar: AndroidAppBar(
        title: state.user!.fullName ?? state.locale!.viewProfile,
        leading: CustomBackButton(context),
        actions: state.user!.id != controller.getUserId
            ? [
                IconButton(
                  onPressed: state.onProfileMenuTap,
                  icon: const CustomIcon(icon: AppIcons.menuDot),
                )
              ]
            : null,
      ),
      cupertinoNavBar: IOSNavigationBar(
        title: state.user!.fullName ?? state.locale!.viewProfile,
        leading: CustomBackButton(context),
        trailing: state.user!.id != controller.getUserId
            ? IconButton(
                onPressed: state.onProfileMenuTap,
                icon: const CustomIcon(icon: AppIcons.menuDot),
              )
            : null,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: BlocConsumer<OtherUserInfoBloc, OtherUserInfoState>(
                listener: (context, uState) {
                  if (uState is OtherUserInfoLoaded) {
                    state.updateUser(state.user);
                  }
                },
                listenWhen: (oldState, newState) =>
                    newState is OtherUserInfoLoaded,
                builder: (context, userInfoState) {
                  if (userInfoState is OtherUserInfoLoading) {
                    return const CustomLoadingWidget(pop: true);
                  } else if (userInfoState is OtherUserInfoLoaded) {
                    return BlocBuilder<UserAdsListBloc, UserAdsListState>(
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
                                  adsList: userAdsState.myAdsList ?? []),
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
                            onRetry: state.onRetry,
                          );
                        } else {
                          return const Offstage();
                        }
                      },
                    );
                  } else if (userInfoState is OtherUserInfoError) {
                    return HttpErrorWidget(
                      failure: userInfoState.failure,
                      onRetry: state.onRetry,
                    );
                  } else {
                    return const Offstage();
                  }
                },
              ),
            ),
            if (state.user!.id != controller.getUserId)
              ViewUserFooter(
                user: state.user,
                onCallTap: state.onCallTap,
                onChatTap: state.onChatTap,
              )
          ],
        ),
      ),
    );
  }
}

class ViewUserExtraInfoCard extends StatelessWidget {
  const ViewUserExtraInfoCard({
    Key? key,
    required this.title,
    required this.detail,
  }) : super(key: key);

  final String title;
  final String? detail;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsetsDirectional.only(
        bottom: StyleConsts.margin,
        start: StyleConsts.margin,
        end: StyleConsts.margin,
      ),
      decoration: StyleConsts.universalDecoration,
      child: Column(
        children: <Widget>[
          const SizedBox(height: StyleConsts.mediumMargin),
          Row(
            children: <Widget>[
              const SizedBox(width: StyleConsts.mediumMargin),
              Expanded(
                child: Text(
                  title,
                  style: TextStyles.textMediumBold.copyWith(fontSize: 16),
                ),
              ),
              const SizedBox(width: StyleConsts.mediumMargin),
            ],
          ),
          const SizedBox(height: StyleConsts.textMargin),
          Row(
            children: <Widget>[
              const SizedBox(width: StyleConsts.mediumMargin),
              Expanded(
                child: Text(
                  detail!,
                  style: TextStyles.textMedium,
                ),
              ),
              const SizedBox(width: StyleConsts.mediumMargin),
            ],
          ),
          const SizedBox(height: StyleConsts.mediumMargin),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:keyboard_dismisser/keyboard_dismisser.dart';

import '../../../../core/widgets/adaptive_scaffold.dart';
import '../../../../core/widgets/widget_view.dart';
import '../../../profile/presentation/bloc/get_user_info_bloc.dart';
import '../cubit/home_search_cubit.dart';
import '../widgets/home_ads_widget.dart';
import '../widgets/home_android_app_bar.dart';
import '../widgets/home_header.dart';
import '../widgets/home_ios_navigation_bar.dart';
import '../widgets/search_ads_widget.dart';
import 'home_page.dart';

class HomePageView extends WidgetView<HomePage, HomePageController> {
  const HomePageView(HomePageController state, {Key? key})
      : super(state, key: key);

  @override
  Widget build(BuildContext context) {
    return AdaptiveScaffold(
      appBar: HomeAndroidAppBar(
        homeSearchController: state.homeSearchController,
        onSearchEditingComplete: state.onSearchEditingComplete,
        onCancelTap: state.onCancelTap,
        focusNode: state.focusNode,
      ),
      cupertinoNavBar: HomeIOSNavigationBar(
        homeSearchController: state.homeSearchController,
        onSearchEditingComplete: state.onSearchEditingComplete,
        onCancelTap: state.onCancelTap,
        focusNode: state.focusNode,
      ),
      body: BlocListener<GetUserInfoBloc, GetUserInfoState>(
        listener: state.userInfoStateHandler,
        child: KeyboardDismisser(
          behavior: HitTestBehavior.opaque,
          gestures: const [
            GestureType.onHorizontalDragStart,
            GestureType.onVerticalDragStart,
          ],
          child: Column(
            children: <Widget>[
              FilterAndSortHeader(
                goToFiltersPage: state.goToFiltersPage,
                onSortButtonTap: state.onSortButtonTap,
              ),
              Expanded(
                child: BlocBuilder<HomeSearchCubit, bool>(
                  builder: (context, isSearching) {
                    return BlocBuilder<GetUserInfoBloc, GetUserInfoState>(
                      builder: (context, userInfoState) {
                        if (userInfoState is GetUserInfoLoading) {
                          return const HomeLoading();
                        } else if (userInfoState is GetUserInfoLoaded) {
                          if (isSearching) {
                            return SearchAdsWidget(
                              homeSearchController: state.homeSearchController,
                              scrollController: state.scrollController,
                              getAds: state.getAds,
                              user: userInfoState.user,
                            );
                          } else {
                            return HomeAdsWidget(
                              homeSearchController: state.homeSearchController,
                              scrollController: state.scrollController,
                              getAds: state.getAds,
                              user: userInfoState.user,
                            );
                          }
                        } else {
                          if (isSearching) {
                            return SearchAdsWidget(
                              homeSearchController: state.homeSearchController,
                              scrollController: state.scrollController,
                              getAds: state.getAds,
                              user: null,
                            );
                          } else {
                            return HomeAdsWidget(
                              homeSearchController: state.homeSearchController,
                              scrollController: state.scrollController,
                              getAds: state.getAds,
                              user: null,
                            );
                          }
                        }
                      },
                    );
                  },
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

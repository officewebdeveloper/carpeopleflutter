import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/app_constants/app_images.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/widgets/adaptive_scaffold.dart';
import '../../../../core/widgets/android_app_bar.dart';
import '../../../../core/widgets/back_button.dart';
import '../../../../core/widgets/custom_error_widget.dart';
import '../../../../core/widgets/custom_loading_widget.dart';
import '../../../../core/widgets/custom_refreshable_list_builder.dart';
import '../../../../core/widgets/http_error_widget.dart';
import '../../../../core/widgets/ios_navigation_bar.dart';
import '../../../../core/widgets/pagination_loading.dart';
import '../../../../core/widgets/widget_view.dart';
import '../../../home/presentation/widgets/car_item.dart';
import '../bloc/bookmarked_ads_list_bloc.dart';
import 'bookmarked_cars_page.dart';

class BookmarkedCarsPageView
    extends WidgetView<BookmarkedCarsPage, BookmarkedCarsPageController> {
  const BookmarkedCarsPageView(BookmarkedCarsPageController state, {Key? key})
      : super(state, key: key);

  @override
  Widget build(BuildContext context) {
    return AdaptiveScaffold(
      appBar: AndroidAppBar(
        title: state.locale!.bookMarkedCars,
        leading: CustomBackButton(context),
      ),
      cupertinoNavBar: IOSNavigationBar(
        title: state.locale!.bookMarkedCars,
        leading: CustomBackButton(context),
      ),
      body: BlocBuilder<BookmarkedAdsListBloc, BookmarkedAdsListState>(
        builder: (context, bookmarkedAdsState) {
          if (bookmarkedAdsState is BookmarkedAdsListLoading) {
            return const CustomLoadingWidget(pop: true);
          } else if (bookmarkedAdsState is BookmarkedAdsListLoaded ||
              bookmarkedAdsState is BookmarkedAdsNextListLoading) {
            return state.getBookmarkedAdsBloc!.bookmarks.isNotEmpty
                ? CustomRefreshableListBuilder(
                    onRefresh: () async => state.onRefresh(context),
                    padding: const EdgeInsetsDirectional.only(
                      bottom: StyleConsts.padding,
                      top: StyleConsts.margin,
                    ),
                    controller: state.scrollController,
                    itemCount: state.getBookmarkedAdsBloc!.hasMore
                        ? state.getBookmarkedAdsBloc!.bookmarks.length + 1
                        : state.getBookmarkedAdsBloc!.bookmarks.length,
                    builder: (BuildContext context, int index) {
                      if (index >=
                          state.getBookmarkedAdsBloc!.bookmarks.length) {
                        return const PaginationLoading();
                      } else {
                        return CarItem(
                          carAd: state.getBookmarkedAdsBloc!.bookmarks[index],
                          onItemTap: () => state.onBookmarkItemTap(
                            context,
                            state.getBookmarkedAdsBloc!.bookmarks[index],
                          ),
                          defaultCarItem: state.defaultCarItem,
                        );
                      }
                    },
                  )
                : Center(
                    child: CustomErrorWidget(
                      svgImage: AppImages.vectorNoBookmarksFound,
                      svgWidth: StyleConsts.noResultFoundVectorSize,
                      svgHeight: StyleConsts.noResultFoundVectorSize,
                      title: state.locale!.noBookmarkedCar,
                      message: state.locale!.noBookmarkedCarDetail,
                      firstButtonTitle: state.locale!.showAds,
                      firstOnTap: () => state.goToHomePage(context),
                    ),
                  );
          } else if (bookmarkedAdsState is BookmarkedAdsListError) {
            return HttpErrorWidget(
              failure: bookmarkedAdsState.failure,
              onRetry: () => state.onRetry(context),
            );
          } else {
            return Center(
              child: CustomErrorWidget(
                svgImage: AppImages.vectorNoBookmarksFound,
                svgWidth: StyleConsts.noResultFoundVectorSize,
                svgHeight: StyleConsts.noResultFoundVectorSize,
                title: state.locale!.noBookmarkedCar,
                message: state.locale!.noBookmarkedCarDetail,
                firstButtonTitle: state.locale!.showAds,
                firstOnTap: () => state.goToHomePage(context),
              ),
            );
          }
        },
      ),
    );
  }
}

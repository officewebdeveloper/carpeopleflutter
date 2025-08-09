import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/app_constants/app_images.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../../../core/widgets/custom_error_widget.dart';
import '../../../../core/widgets/http_error_widget.dart';
import '../../../../core/widgets/pagination_loading.dart';
import '../../../car_detail/presentation/pages/car_detail_page.dart';
import '../../../my_ads/presentation/bloc/my_ads_list_bloc.dart';
import '../../../profile/domain/entities/user.dart';
import '../bloc/ads_list_bloc.dart';
import '../bloc/search_ads_bloc.dart';
import '../cubit/home_search_text_cubit.dart';
import '../cubit/home_search_toggle_cubit.dart';
import 'car_item.dart';
import 'default_car_item.dart';
import 'home_ads_list_widget.dart';

class SearchAdsWidget extends StatefulWidget {
  const SearchAdsWidget({
    Key? key,
    required this.homeSearchController,
    required this.scrollController,
    required this.getAds,
    required this.user,
  }) : super(key: key);

  final TextEditingController? homeSearchController;
  final ScrollController? scrollController;
  final VoidCallback getAds;
  final User? user;

  @override
  State<SearchAdsWidget> createState() => _SearchAdsWidgetState();
}

class _SearchAdsWidgetState extends State<SearchAdsWidget> {
  late SearchAdsBloc searchAdsBloc;
  @override
  Widget build(BuildContext context) {
    DefaultCarItem? defaultCarItem = AppUtil.getDefaultCarItem(context);
    searchAdsBloc = BlocProvider.of<SearchAdsBloc>(context, listen: false);

    return BlocBuilder<SearchAdsBloc, SearchAdsState>(
      builder: (context, searchState) {
        if (searchState is SearchAdsLoading) {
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
              ));
        } else if (searchState is SearchAdsLoaded ||
            searchState is SearchNextAdsLoading) {
          return searchAdsBloc.ads.isNotEmpty
              ? ListView.builder(
                  physics: const ScrollPhysics(),
                  padding: const EdgeInsetsDirectional.only(
                    bottom: StyleConsts.padding,
                    top: StyleConsts.margin,
                  ),
                  shrinkWrap: true,
                  itemCount: searchAdsBloc.hasMore
                      ? searchAdsBloc.ads.length + 1
                      : searchAdsBloc.ads.length,
                  itemBuilder: (context, index) {
                    if (index >= searchAdsBloc.ads.length) {
                      return const PaginationLoading();
                    } else {
                      return CarItem(
                        carAd: searchAdsBloc.ads[index],
                        onItemTap: () {
                          List<Object?> carObjs = [
                            searchAdsBloc.ads[index],
                            null,
                            null,
                          ];
                          Navigator.of(context).pushNamed(
                            CarDetailPage.routeName,
                            arguments: carObjs,
                          );
                        },
                        defaultCarItem: defaultCarItem,
                      );
                    }
                  },
                )
              : _NoSearchResultFound(
                  homeSearchController: widget.homeSearchController,
                );
        } else if (searchState is SearchAdsError) {
          return ListView(
            children: [
              const SizedBox(height: 24),
              HttpErrorWidget(
                failure: searchState.failure,
                onRetry: () => retrySearch(),
              ),
            ],
          );
        } else {
          final MyAdsListState myAdsListState = BlocProvider.of<MyAdsListBloc>(
            context,
            listen: false,
          ).state;
          final AdsListState adsListState = BlocProvider.of<AdsListBloc>(
            context,
            listen: false,
          ).state;
          if (myAdsListState is MyAdsListLoaded &&
              (adsListState is AdsListLoaded ||
                  adsListState is AdsNextListLoading)) {
            return HomeAdsListWidget(
              widget.scrollController,
              defaultCarItem,
              widget.getAds,
              user: widget.user,
            );
          } else {
            return const Offstage();
          }
        }
      },
    );
  }

  void retrySearch() {
    try {
      BlocProvider.of<SearchAdsBloc>(
        context,
        listen: false,
      ).add(PostSearchAdsEvent(
        controller.getUserId,
        widget.homeSearchController!.text.trim(),
        controller.getDefaultCarId,
      ));
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }
}

class _NoSearchResultFound extends StatelessWidget {
  const _NoSearchResultFound({
    Key? key,
    required TextEditingController? homeSearchController,
  })  : _homeSearchController = homeSearchController,
        super(key: key);

  final TextEditingController? _homeSearchController;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context);
    return ListView(
      children: [
        Container(
          height: 450,
          alignment: Alignment.center,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              BlocBuilder<HomeSearchTextCubit, String>(
                builder: (context, searchText) {
                  return CustomErrorWidget(
                    svgImage: AppImages.vectorNoResultFound,
                    svgWidth: StyleConsts.noResultFoundVectorSize,
                    svgHeight: StyleConsts.noResultFoundVectorSize,
                    title: locale!.noResultFound,
                    message: "${locale.noResultFoundForSearch} '$searchText'",
                    firstButtonTitle: locale.cancelSearch,
                    firstOnTap: () {
                      context.read<HomeSearchToggleCubit>().toggle();
                      context
                          .read<SearchAdsBloc>()
                          .add(const ResetSearchAdsEvent());
                      _homeSearchController!.text = '';
                    },
                  );
                },
              )
            ],
          ),
        ),
      ],
    );
  }
}

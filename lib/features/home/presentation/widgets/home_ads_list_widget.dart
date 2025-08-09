import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/widgets/pagination_loading.dart';
import '../../../car_detail/presentation/pages/car_detail_page.dart';
import '../../../profile/domain/entities/user.dart';
import '../bloc/ads_list_bloc.dart';
import 'car_item.dart';
import 'default_car_card.dart';
import 'default_car_item.dart';
import 'filter_no_result_widget.dart';

class HomeAdsListWidget extends StatefulWidget {
  const HomeAdsListWidget(
    this.scrollController,
    this.defaultCarItem,
    this.getAds, {
    Key? key,
    required this.user,
  }) : super(key: key);

  final ScrollController? scrollController;
  final DefaultCarItem? defaultCarItem;
  final VoidCallback getAds;
  final User? user;

  @override
  State<HomeAdsListWidget> createState() => _HomeAdsListWidgetState();
}

class _HomeAdsListWidgetState extends State<HomeAdsListWidget> {
  late AdsListBloc adsListBloc;
  @override
  Widget build(BuildContext context) {
    adsListBloc = BlocProvider.of<AdsListBloc>(context, listen: false);
    return adsListBloc.ads.isNotEmpty
        ? kIsIOS
            ? CustomScrollView(
                controller: widget.scrollController,
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  CupertinoSliverRefreshControl(
                    onRefresh: getAds,
                  ),
                  SliverList(
                    delegate: SliverChildListDelegate(
                      [
                        DefaultCarCard(
                          user: widget.user,
                        ),
                      ],
                    ),
                  ),
                  SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        if (index >= adsListBloc.ads.length) {
                          return const PaginationLoading();
                        } else {
                          return CarItem(
                            carAd: adsListBloc.ads[index],
                            onItemTap: () {
                              Sentry.addBreadcrumb(Breadcrumb(
                                message:
                                    "User clicked on car with id: ${adsListBloc.ads[index].id}",
                              ));
                              List<Object?> carObjs = [
                                adsListBloc.ads[index],
                                null,
                                null,
                              ];
                              Navigator.of(context).pushNamed(
                                CarDetailPage.routeName,
                                arguments: carObjs,
                              );
                            },
                            defaultCarItem: widget.defaultCarItem,
                          );
                        }
                      },
                      childCount: adsListBloc.hasMore
                          ? adsListBloc.ads.length + 1
                          : adsListBloc.ads.length,
                    ),
                  ),
                ],
              )
            : RefreshIndicator(
                onRefresh: getAds,
                child: ListView(
                  controller: widget.scrollController,
                  physics: const AlwaysScrollableScrollPhysics(),
                  children: [
                    DefaultCarCard(user: widget.user),
                    ListView.builder(
                      physics: const ScrollPhysics(),
                      padding: const EdgeInsetsDirectional.only(
                        bottom: StyleConsts.padding,
                      ),
                      shrinkWrap: true,
                      itemCount: adsListBloc.hasMore
                          ? adsListBloc.ads.length + 1
                          : adsListBloc.ads.length,
                      itemBuilder: (context, index) {
                        if (index >= adsListBloc.ads.length) {
                          return const PaginationLoading();
                        } else {
                          return CarItem(
                            carAd: adsListBloc.ads[index],
                            onItemTap: () {
                              List<Object?> carObjs = [
                                adsListBloc.ads[index],
                                null,
                                null,
                              ];
                              Navigator.of(context).pushNamed(
                                CarDetailPage.routeName,
                                arguments: carObjs,
                              );
                            },
                            defaultCarItem: widget.defaultCarItem,
                          );
                        }
                      },
                    )
                  ],
                ),
              )
        : ListView(
            children: const [
              SizedBox(height: 40),
              FilterNoResultWidget(),
            ],
          );
  }

  Future<void> getAds() async => widget.getAds();
}

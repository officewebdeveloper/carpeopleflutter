import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/widgets/http_error_widget.dart';
import '../../../my_ads/presentation/bloc/my_ads_list_bloc.dart';
import '../../../profile/domain/entities/user.dart';
import '../bloc/ads_list_bloc.dart';
import 'default_car_item.dart';
import 'home_ads_list_widget.dart';

class HomeAdsWidget extends StatefulWidget {
  const HomeAdsWidget({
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
  State<HomeAdsWidget> createState() => _HomeAdsWidgetState();
}

class _HomeAdsWidgetState extends State<HomeAdsWidget> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AdsListBloc, AdsListState>(
      builder: (context, adsListState) {
        if (adsListState is AdsListLoaded ||
            adsListState is AdsNextListLoading) {
          return BlocBuilder<MyAdsListBloc, MyAdsListState>(
            builder: (context, myAdsListState) {
              if (myAdsListState is MyAdsListLoading) {
                return const HomeLoading();
              } else if (myAdsListState is MyAdsListLoaded) {
                DefaultCarItem? defaultCarItem =
                    AppUtil.getDefaultCarItem(context);
                return HomeAdsListWidget(
                  widget.scrollController,
                  defaultCarItem,
                  widget.getAds,
                  user: widget.user,
                );
              } else if (myAdsListState is MyAdsListError) {
                return HttpErrorWidget(
                  failure: myAdsListState.failure,
                  onRetry: widget.getAds,
                );
              } else {
                return const Offstage();
              }
            },
          );
        } else if (adsListState is AdsListError) {
          return HttpErrorWidget(
            failure: adsListState.failure,
            onRetry: widget.getAds,
          );
        } else {
          return const HomeLoading();
        }
      },
    );
  }
}

class HomeLoading extends StatelessWidget {
  const HomeLoading({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(
              AppColors.accentColor,
            ),
          ),
        ],
      ),
    );
  }
}

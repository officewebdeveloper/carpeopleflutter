import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/enums/new_car_mode.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../home/domain/entities/car_ad.dart';
import '../../../new_car/presentation/pages/new_car_page.dart';
import '../bloc/my_ads_bloc.dart';
import 'ad_car_item.dart';
import 'car_ad_tag_widget.dart';

class MyAdsIosListView extends StatelessWidget {
  const MyAdsIosListView({
    Key? key,
    required this.controller,
    required this.myAdsState,
    required AppLocalizations? locale,
    required this.onTap,
  })  : _locale = locale,
        super(key: key);

  final GetStorageController controller;
  final MyAdsLoaded myAdsState;
  final AppLocalizations? _locale;
  final Function(CarAdTagWidget tag, CarAd carAd) onTap;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      slivers: [
        CupertinoSliverRefreshControl(
          onRefresh: () async => BlocProvider.of<MyAdsBloc>(
            context,
            listen: false,
          ).add(
            GetMyAdsEvent(controller.getUserId),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsetsDirectional.only(
            bottom: StyleConsts.mediumMargin,
            top: StyleConsts.margin,
          ),
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final tag = CarAdTagWidget(
                  title: AppUtil.getBadgeTitle(
                    _locale!,
                    myAdsState.myAdsList[index].status!,
                  ),
                  color: AppUtil.getAdStateColor(
                    myAdsState.myAdsList[index].status!,
                  ),
                );
                return AdCarItem(
                  index: index,
                  carAd: myAdsState.myAdsList[index],
                  tag: tag,
                  onTap: () => onTap(tag, myAdsState.myAdsList[index]),
                  action: myAdsState.myAdsList[index].status == 5
                      ? CustomButton(
                          onTap: () {
                            controller.updateAdTrackId(
                              myAdsState.myAdsList[index].id,
                            );
                            Navigator.of(context).pushNamed(
                              NewCarPage.routeName,
                              arguments: NewCarMode.editAd,
                            );
                          },
                          title: _locale!.editAd,
                          width: double.infinity,
                          margin: const EdgeInsets.symmetric(
                            horizontal: StyleConsts.mediumMargin,
                          ),
                        )
                      : null,
                );
              },
              childCount: myAdsState.myAdsList.length,
            ),
          ),
        ),
      ],
    );
  }
}

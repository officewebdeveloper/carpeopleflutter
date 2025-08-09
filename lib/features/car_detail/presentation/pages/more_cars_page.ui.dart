import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/app_constants/app_images.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/widgets/adaptive_scaffold.dart';
import '../../../../core/widgets/android_app_bar.dart';
import '../../../../core/widgets/back_button.dart';
import '../../../../core/widgets/custom_error_widget.dart';
import '../../../../core/widgets/custom_loading_widget.dart';
import '../../../../core/widgets/http_error_widget.dart';
import '../../../../core/widgets/ios_navigation_bar.dart';
import '../../../../core/widgets/widget_view.dart';
import '../../../home/presentation/widgets/car_item.dart';
import '../../../nav_manager/presentation/cubit/nav_manager_cubit.dart';
import '../../../nav_manager/presentation/pages/nav_manager.dart';
import '../bloc/more_cars_bloc.dart';
import 'car_detail_page.dart';
import 'more_cars_page.dart';

class MoreCarsPageView
    extends WidgetView<MoreCarsPage, MoreCarsPageController> {
  const MoreCarsPageView(MoreCarsPageController state, {Key? key})
      : super(state, key: key);

  @override
  Widget build(BuildContext context) {
    return AdaptiveScaffold(
      appBar: AndroidAppBar(
        title: state.getTitle(state.moreType),
        leading: CustomBackButton(context),
      ),
      cupertinoNavBar: IOSNavigationBar(
        title: state.getTitle(state.moreType),
        leading: CustomBackButton(context),
      ),
      body: BlocBuilder<MoreCarsBloc, MoreCarsState>(
        builder: (context, moreCars) {
          if (moreCars is MoreCarsLoading) {
            return const CustomLoadingWidget(pop: true);
          } else if (moreCars is MoreCarsLoaded) {
            return moreCars.moreCars.isNotEmpty
                ? ListView.builder(
                    padding: const EdgeInsetsDirectional.only(
                      bottom: StyleConsts.margin,
                      top: StyleConsts.margin,
                    ),
                    itemCount: moreCars.moreCars.length,
                    itemBuilder: (context, index) {
                      return CarItem(
                        carAd: moreCars.moreCars[index],
                        onItemTap: () {
                          List<Object?> carObjs = [
                            moreCars.moreCars[index],
                            null,
                            null,
                          ];
                          Navigator.of(context).pushNamed(
                            CarDetailPage.routeName,
                            arguments: carObjs,
                          );
                        },
                        defaultCarItem: AppUtil.getDefaultCarItem(context),
                      );
                    })
                : Center(
                    child: CustomErrorWidget(
                      svgImage: AppImages.vectorNoAdsFound,
                      svgWidth: 220,
                      svgHeight: 140,
                      title: state.locale!.noCarFound,
                      message:
                          '${state.getTitle(state.moreType)} ${state.locale!.noCarFoundDetail}',
                      firstButtonTitle: state.locale!.showOtherAds,
                      firstOnTap: () {
                        context.read<NavManagerCubit>().changePage(0);
                        Navigator.of(context).pushNamedAndRemoveUntil(
                            NavManager.routeName,
                            (Route<dynamic> route) => false);
                      },
                    ),
                  );
          } else if (moreCars is MoreCarsError) {
            return HttpErrorWidget(
              failure: moreCars.failure,
              onRetry: state.onRetry,
            );
          } else {
            return const Offstage();
          }
        },
      ),
    );
  }
}

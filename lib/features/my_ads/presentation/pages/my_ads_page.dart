import 'package:card_swiper/card_swiper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:get/get.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:swappy/core/enums/alert_type.dart';
import 'package:swappy/core/widgets/custom_alert_sheet.dart';
import 'package:swappy/features/swap/presentation/bloc/get_swap_requests_bloc.dart';
import 'package:swappy/features/swap/presentation/bloc/swap_live_bloc.dart';

import '../../../../core/enums/confirmation_action.dart';
import '../../../../core/enums/delete_source.dart';
import '../../../../core/enums/new_car_mode.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../../car_detail/presentation/pages/car_detail_page.dart';
import '../../../home/domain/entities/car_ad.dart';
import '../../../home/presentation/cubit/default_calculate_car_cubit.dart';
import '../../../new_car/presentation/bloc/new_add_blocs/start_ad_bloc.dart';
import '../../../new_car/presentation/pages/new_car_page.dart';
import '../../data/models/tag_model.dart';
import '../bloc/delete_ad_bloc.dart';
import '../bloc/my_ads_bloc.dart';
import '../bloc/my_ads_list_bloc.dart';
import '../widgets/car_ad_tag_widget.dart';
import '../widgets/my_ad_bottom_sheet.dart';
import 'my_ads_page.ui.dart';

bool hasSetItems = false;
bool isMyAdsLoaded = false;
int counter = 0;

class MyAdsPage extends StatefulWidget {
  const MyAdsPage({Key? key}) : super(key: key);

  @override
  State<MyAdsPage> createState() => MyAdsPageController();
}

class MyAdsPageController extends State<MyAdsPage>
    with AutomaticKeepAliveClientMixin {
  late StartAdBloc startAdBloc;
  MyAdsBloc? getMyAdsBloc;
  CarAd? carAd;
  AppLocalizations? locale;
  SwiperController? swiperController;
  bool hasSwapRequests = false;
  bool hasSwapLive = false;

  GetStorageController? controller;
  @override
  void initState() {
    super.initState();
    _initComponent();
  }

  void _initComponent() {
    controller = Get.put(GetStorageController());
    swiperController = SwiperController();
    Future.delayed(Duration.zero, () {
      startAdBloc = BlocProvider.of<StartAdBloc>(context, listen: false);
      getMyAdsBloc = BlocProvider.of<MyAdsBloc>(context, listen: false);

      if (!isMyAdsLoaded) {
        if (getMyAdsBloc!.state is! MyAdsLoaded) {
          getMyAdsBloc!.add(
            GetMyAdsEvent(controller!.getUserId),
          );
          isMyAdsLoaded = true;
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    locale = AppLocalizations.of(context);
    return MyAdsPageView(this);
  }

  Future<void> onRefresh() async => myAdsRetry();

  void onAdTap(CarAdTagWidget tag, CarAd carAd) {
    final TagModel tagItem = TagModel(
      tagTitle: tag,
      infoTitle: locale!.swappy,
      infoDetail: carAd.adminMessage,
    );

    List<Object?> listOfObjs = [
      carAd,
      tagItem,
      null,
    ];
    Navigator.of(context).pushNamed(
      CarDetailPage.routeName,
      arguments: listOfObjs,
    );
  }

  void startAdTap() {
    AppUtil.showLoading(context);
    startAdBloc.add(
      GetStartAdEvent(
        controller!.getUserId,
        1,
      ),
    );
  }

  void myAdsRetry() {
    getMyAdsBloc!.add(
      GetMyAdsEvent(
        controller!.getUserId,
      ),
    );
    BlocProvider.of<GetSwapRequestsBloc>(
      context,
      listen: false,
    ).add(
      GetGetSwapRequestsEvent(
        controller!.getUserId,
      ),
    );
    BlocProvider.of<SwapLiveBloc>(
      context,
      listen: false,
    ).add(
      GetSwapLiveEvent(controller!.getUserId),
    );
  }

  void deleteAdHandler(BuildContext context, DeleteAdState deleteState) {
    if (deleteState is DeleteAdError) {
      if (deleteState.source == DeleteSource.myAds) {
        Navigator.of(context).pop();
        AppUtil.showToast(deleteState.errorMessage);
      }
    }

    if (deleteState is DeleteAdLoaded) {
      if (deleteState.source == DeleteSource.myAds) {
        AppUtil.updateDefaultCar(context, deleteState.myAdsList);
        Navigator.of(context).pop();
        AppUtil.showToast(locale!.adDeleted);
        getMyAdsBloc!.add(
          GetMyAdsEvent(controller!.getUserId),
        );
        context.read<MyAdsListBloc>().add(
              GetMyAdsListEvent(controller!.getUserId),
            );
        AppUtil.getAds(context);
      }
    }

    if (deleteState is HibernateAdError) {
      Navigator.of(context).pop();
      //print(deleteState.errorMessage);
      AppUtil.showToast(deleteState.errorMessage);
    }

    if (deleteState is HibernateAdLoaded) {
      Navigator.of(context).pop();
      getMyAdsBloc!.add(
        GetMyAdsEvent(controller!.getUserId),
      );
      context.read<MyAdsListBloc>().add(
            GetMyAdsListEvent(controller!.getUserId),
          );
      AppUtil.getAds(context);
      if (deleteState.isHibernated) {
        AppUtil.showToast(
          locale!.deactivatedSuccessfuly,
        );
      } else {
        AppUtil.showToast(
          locale!.activatedSuccessfuly,
        );
      }
    }
  }

  void updateDefaultCarss(MyAdsLoaded myAdsState) {
    if (myAdsState.myAdsList.isNotEmpty) {
      Future.delayed(const Duration(milliseconds: 200), () {
        setState(() {
          carAd = myAdsState.myAdsList.first;
        });
      });
    } else {
      Future.delayed(const Duration(milliseconds: 200), () {
        if (carAd != null) {
          setState(() {
            carAd = null;
          });
        }
      });
    }

    if (myAdsState.myAdsList.isNotEmpty &&
        myAdsState.myAdsList.length == 1 &&
        myAdsState.myAdsList.first.status != 4) {
      controller!.updateDefaultCar(0);
      controller!.updateDefaultCarId(myAdsState.myAdsList.first.id);
      controller!
          .updateDefaultCarStatus(myAdsState.myAdsList.first.status as int?);
      context.read<DefaultCalculateCarCubit>().setSelectedIndex({
        "index": 0,
        "id": myAdsState.myAdsList.first.id,
      });
    }

    if (myAdsState.myAdsList.isNotEmpty && myAdsState.myAdsList.length != 1) {
      List<CarAd> carAds =
          myAdsState.myAdsList.where((element) => element.status != 4).toList();

      if (carAds.isNotEmpty) {
        int lastDefaultCarIndex = carAds.indexWhere(
          (car) => car.id == controller!.getDefaultCarId,
        );

        if (lastDefaultCarIndex == -1) {
          controller!.updateDefaultCar(carAds.length - 1);
          controller!.updateDefaultCarId(carAds.last.id);
          controller!.updateDefaultCarStatus(carAds.last.status as int?);
          context.read<DefaultCalculateCarCubit>().setSelectedIndex({
            "index": carAds.length - 1,
            "id": carAds.last.id,
          });
        }
      }
    }
  }

  void startAdHandler(BuildContext context, StartAdState startAdState) {
    if (startAdState is StartAdError) {
      if (startAdState.source == 1) {
        Navigator.of(context).pop();
        AppUtil.showFailureToast(
          context,
          startAdState.failure,
        );
      }
    }

    if (startAdState is StartAdLoaded) {
      if (startAdState.source == 1) {
        if (startAdState.startAd.isNew!) {
          Navigator.of(context).pop();
          controller!.updateAdTrackId(
            startAdState.startAd.trackId,
          );
          Navigator.of(context).pushNamed(
            NewCarPage.routeName,
            arguments: NewCarMode.add,
          );
        } else {
          Navigator.of(context).pop();
          controller!.updateAdTrackId(
            startAdState.startAd.trackId,
          );
          Navigator.of(context).pushNamed(
            NewCarPage.routeName,
            arguments: NewCarMode.completeAd,
          );
        }
      }
    }
  }

  void onStartAdTap() {
    AppUtil.showLoading(context);
    context.read<StartAdBloc>().add(
          GetStartAdEvent(
            controller!.getUserId,
            0,
          ),
        );
  }

  void fabStartAdHandler(BuildContext context, StartAdState startAdState) {
    if (startAdState is StartAdError) {
      if (startAdState.source == 0) {
        Navigator.of(context).pop();
        AppUtil.showFailureToast(context, startAdState.failure);
      }
    }

    if (startAdState is StartAdLoaded) {
      if (startAdState.source == 0) {
        if (startAdState.startAd.isNew!) {
          Navigator.of(context).pop();
          controller!.updateAdTrackId(
            startAdState.startAd.trackId,
          );
          Navigator.of(context).pushNamed(
            NewCarPage.routeName,
            arguments: NewCarMode.add,
          );
        } else {
          Navigator.of(context).pop();
          controller!.updateAdTrackId(
            startAdState.startAd.trackId,
          );
          Navigator.of(context).pushNamed(
            NewCarPage.routeName,
            arguments: NewCarMode.completeAd,
          );
        }
      }
    }
  }

  @override
  bool get wantKeepAlive => true;

  void myAdsStateHandler(BuildContext context, MyAdsState myAdsState) {
    if (myAdsState is MyAdsLoaded) {
      updateDefaultCarss(myAdsState);
    }
  }

  void onMenuTap() {
    if (carAd != null) {
      showMaterialModalBottomSheet(
        backgroundColor: Colors.transparent,
        context: context,
        builder: (_) => MyAdBottomSheet(
          index: 0,
          isHibernate: carAd!.isHibernate,
          onTapOne: () {},
          onTapTwo: () {
            // ! ADD UPDATE CONTROLS
            Navigator.of(context).pop();
            controller!.updateAdTrackId(carAd!.id);
            Navigator.of(context).pushNamed(
              NewCarPage.routeName,
              arguments: NewCarMode.editAd,
            );
          },
          onTapThree: () {
            Navigator.of(context).pop();

            if (hasSwapLive || hasSwapRequests) {
              showModalBottomSheet(
                context: context,
                backgroundColor: Colors.transparent,
                isScrollControlled: true,
                builder: (_) => CustomAlertSheet(
                  alertType: AlertType.warning,
                  title: locale!.cannotDeleteCar,
                  description: locale!.cannotDeleteCarDetail,
                  btnTap: () => Navigator.pop(context),
                  btnTitle: locale!.ok,
                ),
              );
            } else {
              AppUtil.showConfirmBottomSheet(
                context,
                confirmationAction: ConfirmationAction.delete,
                title: locale!.deleteAd,
                message: locale!.areYouSureYouWantToDeleteThisAd,
                yesTitle: locale!.delete,
                noTitle: locale!.back,
                yesAction: () {
                  AppUtil.showLoading(context);
                  BlocProvider.of<DeleteAdBloc>(
                    context,
                    listen: false,
                  ).add(PostDeleteAdEvent(
                    locale,
                    carAd!.id,
                    DeleteSource.myAds,
                  ));
                },
                noAction: () {},
              );
            }
          },
          onTapHibernate: () {
            // Activate or deactivate ad
            Navigator.of(context).pop();

            if (hasSwapLive || hasSwapRequests) {
              showModalBottomSheet(
                context: context,
                backgroundColor: Colors.transparent,
                isScrollControlled: true,
                builder: (_) => CustomAlertSheet(
                  alertType: AlertType.warning,
                  title: locale!.cannotDeactivateCar,
                  description: locale!.cannotDeactivateCarDetail,
                  btnTap: () => Navigator.pop(context),
                  btnTitle: locale!.ok,
                ),
              );
            } else {
              AppUtil.showConfirmBottomSheet(
                context,
                confirmationAction: carAd!.isHibernate != null
                    ? carAd!.isHibernate!
                        ? ConfirmationAction.confirm
                        : ConfirmationAction.hibernate
                    : ConfirmationAction.hibernate,
                title: carAd!.isHibernate != null
                    ? carAd!.isHibernate!
                        ? locale!.activateAd
                        : locale!.deactivateAd
                    : locale!.deactivateAd,
                message: carAd!.isHibernate != null
                    ? carAd!.isHibernate!
                        ? locale!.areYouSureYouWantToActivateAd
                        : locale!.areYouSureYouWantToActivateAdIfSo
                    : locale!.areYouSureYouWantToActivateAdIfSo,
                yesTitle: carAd!.isHibernate != null
                    ? carAd!.isHibernate!
                        ? locale!.activate
                        : locale!.deactivate
                    : locale!.deactivate,
                noTitle: locale!.back,
                yesAction: () {
                  AppUtil.showLoading(context);
                  BlocProvider.of<DeleteAdBloc>(
                    context,
                    listen: false,
                  ).add(PutHibernateAdEvent(
                    locale,
                    carAd!.id,
                    carAd!.isHibernate != null
                        ? carAd!.isHibernate!
                            ? false
                            : true
                        : true,
                  ));
                },
                noAction: () {},
              );
            }
          },
        ),
      );
    }
  }

  void swapLiveHandler(BuildContext context, SwapLiveState state) {
    if (state is SwapLiveLoaded) {
      hasSwapLive = state.swapLive.isNotEmpty;
    }
  }

  void swapRequestsHandler(BuildContext context, GetSwapRequestsState state) {
    if (state is GetSwapRequestsLoaded) {
      hasSwapLive = state.swapRequests.isNotEmpty;
    }
  }
}

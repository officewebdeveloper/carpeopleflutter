import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:swappy/core/enums/alert_type.dart';
import 'package:swappy/core/widgets/custom_alert_sheet.dart';
import 'package:swappy/features/swap/presentation/bloc/get_swap_requests_bloc.dart';
import 'package:swappy/features/swap/presentation/bloc/swap_live_bloc.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/enums/confirmation_action.dart';
import '../../../../core/enums/delete_source.dart';
import '../../../../core/enums/new_car_mode.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../../../home/domain/entities/car_ad.dart';
import '../../../my_ads/data/models/tag_model.dart';
import '../../../my_ads/presentation/bloc/delete_ad_bloc.dart';
import '../../../new_car/presentation/pages/new_car_page.dart';
import '../../domain/entities/ad_price.dart';
import 'no_swap_button_widget.dart';

class CarDetailFooter extends StatelessWidget {
  const CarDetailFooter({
    Key? key,
    required this.carAd,
    required this.infoTag,
    required this.controller,
    required this.isFromReceivedPage,
    required this.myCars,
    required this.onSwapTap,
    required this.deleteAdStateHandler,
  }) : super(key: key);

  final CarAd? carAd;
  final TagModel? infoTag;
  final GetStorageController controller;
  final bool? isFromReceivedPage;
  final List<AdPrice>? myCars;
  final VoidCallback onSwapTap;
  final Function(DeleteAdState state) deleteAdStateHandler;

  @override
  Widget build(BuildContext context) {
    if (isFromReceivedPage == null) {
      if (infoTag != null || carAd!.user!.id == controller.getUserId) {
        if (infoTag?.showFooter ?? true) {
          return _Footer(
            carAd: carAd,
            infoTag: infoTag,
            controller: controller,
            onSwapTap: onSwapTap,
            deleteAdStateHandler: deleteAdStateHandler,
          );
        } else {
          return const Offstage();
        }
      } else {
        if (carAd!.user!.id != controller.getUserId) {
          if (carAd!.price! > 0) {
            if (carAd!.showSwapBtn != null && carAd!.showSwapBtn!) {
              if (carAd!.isHibernate == null ||
                  (carAd!.isHibernate != null && !carAd!.isHibernate!)) {
                if (myCars != null &&
                    myCars!.isNotEmpty &&
                    AppUtil.getDefaultCarPrice(controller, myCars) != null) {
                  return _Footer(
                    carAd: carAd,
                    infoTag: infoTag,
                    controller: controller,
                    onSwapTap: onSwapTap,
                    deleteAdStateHandler: deleteAdStateHandler,
                  );
                } else {
                  return const Offstage();
                }
              } else {
                return const Offstage();
              }
            } else {
              if (myCars != null &&
                  myCars!.isNotEmpty &&
                  AppUtil.getDefaultCarPrice(controller, myCars) != null) {
                return const NoSwapButtonWidget();
              } else {
                return const Offstage();
              }
            }
          } else {
            return const Offstage();
          }
        } else {
          return const Offstage();
        }
      }
    } else {
      return const Offstage();
    }
  }
}

class _Footer extends StatelessWidget {
  const _Footer({
    Key? key,
    required this.carAd,
    required this.infoTag,
    required this.controller,
    required this.onSwapTap,
    required this.deleteAdStateHandler,
  }) : super(key: key);

  final CarAd? carAd;
  final TagModel? infoTag;
  final GetStorageController controller;
  final VoidCallback onSwapTap;
  final Function(DeleteAdState state) deleteAdStateHandler;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const CustomDivider(),
        Container(
          height: StyleConsts.footerHeight,
          width: double.maxFinite,
          decoration: StyleConsts.footerDecoration,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              carAd!.user!.id != controller.getUserId
                  ? CustomButton(
                      onTap: onSwapTap,
                      title: locale!.swap,
                      width: double.infinity,
                      margin: const EdgeInsets.all(StyleConsts.padding),
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        BlocListener<DeleteAdBloc, DeleteAdState>(
                          listener: (context, state) =>
                              deleteAdStateHandler(state),
                          child: Expanded(
                            child: CustomButton(
                              onTap: () {
                                final swapRequestsState =
                                    BlocProvider.of<GetSwapRequestsBloc>(
                                            context)
                                        .state;

                                final swapLiveState =
                                    BlocProvider.of<SwapLiveBloc>(context)
                                        .state;

                                if (swapRequestsState
                                        is GetSwapRequestsLoaded &&
                                    swapLiveState is SwapLiveLoaded) {
                                  if (swapLiveState.swapLive.isEmpty &&
                                      swapRequestsState.swapRequests.isEmpty) {
                                    showDeleteBottomSheet(context, locale!);
                                  } else {
                                    showModalBottomSheet(
                                      context: context,
                                      backgroundColor: Colors.transparent,
                                      isScrollControlled: true,
                                      builder: (_) => CustomAlertSheet(
                                        alertType: AlertType.warning,
                                        title: locale!.cannotDeleteCar,
                                        description:
                                            locale.cannotDeleteCarDetail,
                                        btnTap: () => Navigator.pop(context),
                                        btnTitle: locale.ok,
                                      ),
                                    );
                                  }
                                } else {
                                  showDeleteBottomSheet(context, locale!);
                                }
                              },
                              title: locale!.deleteAd,
                              width: double.infinity,
                              margin: const EdgeInsetsDirectional.only(
                                start: StyleConsts.padding,
                                end: StyleConsts.margin,
                              ),
                              color: AppColors.lightButtonBG,
                              textColor: AppColors.textSubtitleColor,
                            ),
                          ),
                        ),
                        Expanded(
                          child: CustomButton(
                            onTap: () {
                              Navigator.of(context).pop();
                              controller.updateAdTrackId(carAd!.id);
                              Navigator.of(context).pushNamed(
                                NewCarPage.routeName,
                                arguments: NewCarMode.editAd,
                              );
                            },
                            title: locale.editAd,
                            width: double.infinity,
                            margin: const EdgeInsetsDirectional.only(
                              end: StyleConsts.padding,
                              start: StyleConsts.margin,
                            ),
                          ),
                        ),
                      ],
                    ),
            ],
          ),
        ),
      ],
    );
  }

  void showDeleteBottomSheet(BuildContext context, AppLocalizations locale) {
    AppUtil.showConfirmBottomSheet(
      context,
      confirmationAction: ConfirmationAction.delete,
      title: locale.deleteAd,
      message: locale.areYouSureYouWantToDeleteThisAd,
      yesTitle: locale.delete,
      noTitle: locale.cancel,
      yesAction: () {
        if (infoTag != null) {
          Navigator.of(context).pop();
          AppUtil.showLoading(context);
          context.read<DeleteAdBloc>().add(
                PostDeleteAdEvent(
                  locale,
                  carAd!.id,
                  DeleteSource.myAds,
                ),
              );
        } else {
          AppUtil.showLoading(context);
          context.read<DeleteAdBloc>().add(
                PostDeleteAdEvent(
                  locale,
                  carAd!.id,
                  DeleteSource.carDetail,
                ),
              );
        }
      },
      noAction: () {},
    );
  }
}

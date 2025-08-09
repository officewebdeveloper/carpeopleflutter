import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:persian_tools/persian_tools.dart';

import '../../../../core/app_constants/app_images.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/enums/new_car_mode.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_image.dart';
import '../../../my_ads/presentation/bloc/my_ads_list_bloc.dart';
import '../../../nav_manager/presentation/cubit/nav_manager_cubit.dart';
import '../../../new_car/presentation/bloc/new_add_blocs/start_ad_bloc.dart';
import '../../../new_car/presentation/pages/new_car_page.dart';
import '../../../profile/domain/entities/user.dart';
import '../../domain/entities/car_ad.dart';
import '../cubit/default_calculate_car_cubit.dart';
import 'default_car_bottom_sheet.dart';
import 'default_car_item.dart';

class DefaultCarCard extends StatefulWidget {
  final User? user;
  const DefaultCarCard({
    Key? key,
    required this.user,
  }) : super(key: key);

  @override
  State<DefaultCarCard> createState() => _DefaultCarCardState();
}

class _DefaultCarCardState extends State<DefaultCarCard> {
  List<DefaultCarItem> _defaultCarsList = [];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MyAdsListBloc, MyAdsListState>(
      builder: (context, adsPriceState) {
        if (adsPriceState is MyAdsListLoaded) {
          List<DefaultCarItem>? defaultCars = getDefaultCars(adsPriceState);

          return Align(
            child: BlocListener<StartAdBloc, StartAdState>(
              listener: startAdStateHandler,
              child: Container(
                width: double.infinity,
                margin: const EdgeInsetsDirectional.all(StyleConsts.margin),
                decoration: StyleConsts.defaultDecoration,
                child: Material(
                  color: Colors.transparent,
                  child: defaultCars != null && defaultCars.isNotEmpty
                      ? _DefaultPricedCar(defaultCars: defaultCars)
                      : _NoDefaultCarWidget(user: widget.user),
                ),
              ),
            ),
          );
        } else {
          return const SizedBox(height: 12);
        }
      },
    );
  }

  List<DefaultCarItem>? getDefaultCars(MyAdsListLoaded adsPriceState) {
    if (adsPriceState.myAdsList.isNotEmpty) {
      if (_defaultCarsList.isNotEmpty) {
        _defaultCarsList.clear();
      }
      List<CarAd> carAds = adsPriceState.myAdsList
          .where((element) => element.status != 4)
          .toList();
      _defaultCarsList = carAds
          .asMap()
          .map((index, value) => MapEntry(
                index,
                DefaultCarItem(
                  index: index,
                  carImage: value.adFiles!.first.imageUrl,
                  carName: '${value.car!.brandName} ${value.car!.model}',
                  isPriced: value.status == 1 ? true : false,
                  price: value.price,
                  id: value.id,
                  carClass: value.carClass,
                ),
              ))
          .values
          .toList();
      return carAds
          .asMap()
          .map((index, value) {
            return MapEntry(
              index,
              DefaultCarItem(
                index: index,
                carImage: value.adFiles!.first.imageUrl,
                carName: '${value.car!.brandName} ${value.car!.model}',
                isPriced: value.status == 1 ? true : false,
                price: value.price,
                id: value.id,
                carClass: value.carClass,
              ),
            );
          })
          .values
          .toList();
    }
    return null;
  }

  void startAdStateHandler(BuildContext context, StartAdState startAdState) {
    if (startAdState is StartAdError) {
      if (startAdState.source == 2) {
        Navigator.of(context).pop();
        AppUtil.showFailureToast(context, startAdState.failure);
      }
    }

    if (startAdState is StartAdLoaded) {
      if (startAdState.source == 2) {
        if (startAdState.startAd.isNew!) {
          Navigator.of(context).pop();
          controller.updateAdTrackId(
            startAdState.startAd.trackId,
          );
          Navigator.of(context).pushNamed(
            NewCarPage.routeName,
            arguments: NewCarMode.add,
          );
          context.read<NavManagerCubit>().changePage(1);
        } else {
          Navigator.of(context).pop();
          controller.updateAdTrackId(
            startAdState.startAd.trackId,
          );
          Navigator.of(context).pushNamed(
            NewCarPage.routeName,
            arguments: NewCarMode.completeAd,
          );
          context.read<NavManagerCubit>().changePage(1);
        }
      }
    }
  }
}

class _DefaultPricedCar extends StatelessWidget {
  const _DefaultPricedCar({
    Key? key,
    required this.defaultCars,
  }) : super(key: key);

  final List<DefaultCarItem> defaultCars;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context);
    return InkWell(
      borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
      onTap: () {
        showModalBottomSheet(
          backgroundColor: Colors.white,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(
                StyleConsts.bottomSheetRadius,
              ),
              topRight: Radius.circular(
                StyleConsts.bottomSheetRadius,
              ),
            ),
          ),
          isScrollControlled: true,
          context: context,
          builder: (_) => DefaultCarBottomSheet(
            defaultCars,
            onUploadMyCarTap: () {
              Navigator.pop(context);
              AppUtil.showLoading(context);
              context.read<StartAdBloc>().add(
                    GetStartAdEvent(
                      controller.getUserId,
                      2,
                    ),
                  );
            },
          ),
        );
      },
      child: BlocBuilder<DefaultCalculateCarCubit, Map<String, dynamic>>(
        builder: (context, state) {
          if (state["index"] >= defaultCars.length) {
            return const Offstage();
          } else {
            return defaultCars[state["index"]].isPriced
                ? Container(
                    margin: const EdgeInsetsDirectional.only(
                      start: StyleConsts.mediumMargin,
                      end: StyleConsts.mediumMargin,
                      top: StyleConsts.mediumMargin,
                      bottom: StyleConsts.mediumMargin,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              locale!.myCar,
                              style: TextStyles.textMediumBold,
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          defaultCars[state["index"]].carName,
                          style: TextStyles.textSmall,
                          overflow: TextOverflow.ellipsis,
                        ),
                        if (defaultCars[state["index"]].carClass != null)
                          const SizedBox(height: 4),
                        if (defaultCars[state["index"]].carClass != null)
                          Row(
                            children: <Widget>[
                              Row(
                                children: [
                                  Text(
                                    AppLocalizations.of(context)!.className,
                                    style: TextStyles.textSmall,
                                  ),
                                  const SizedBox(width: 4),
                                  Container(
                                    width: 18,
                                    height: 18,
                                    decoration: const BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: AppColors.accentColor,
                                    ),
                                    child: Center(
                                      child: Text(
                                        defaultCars[state["index"]].carClass !=
                                                null
                                            ? defaultCars[state["index"]]
                                                        .carClass !=
                                                    null
                                                ? defaultCars[state["index"]]
                                                    .carClass!
                                                    .className!
                                                    .replaceAll("Class ", "")
                                                : ""
                                            : "-",
                                        style: TextStyles.textSmallBold
                                            .copyWith(color: Colors.white),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Text(
                                  ' / ${AppLocalizations.of(context)!.currency} ${defaultCars[state["index"]].carClass != null ? addCommas(defaultCars[state["index"]].carClass!.lowPrice!) : "N/A"}',
                                  style: TextStyles.textSmallBold),
                              Text(' ${AppLocalizations.of(context)!.to} ',
                                  style: TextStyles.textSmall),
                              Text(
                                  '${AppLocalizations.of(context)!.currency} ${defaultCars[state["index"]].carClass != null ? addCommas(defaultCars[state["index"]].carClass!.highPrice!) : "N/A"}',
                                  style: TextStyles.textSmallBold),
                            ],
                          ),
                      ],
                    ),
                  )
                : _ValueProccessingWidget(
                    selectedCarImage: defaultCars[state["index"]].carImage,
                  );
          }
        },
      ),
    );
  }
}

class _ValueProccessingWidget extends StatelessWidget {
  const _ValueProccessingWidget({
    Key? key,
    required this.selectedCarImage,
  }) : super(key: key);

  final String? selectedCarImage;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    return Container(
      margin: const EdgeInsetsDirectional.only(
        start: StyleConsts.mediumMargin,
        end: StyleConsts.mediumMargin,
        top: StyleConsts.mediumMargin,
        bottom: StyleConsts.mediumMargin,
      ),
      child: Column(
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Expanded(
                child: Text(
                  locale.yourAdWillBeReviewedShortly,
                  style: TextStyles.textMediumBold,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Container(
                width: 46,
                height: 26,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(
                    8,
                  ),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(
                    8,
                  ),
                  child: CustomImage(
                    imageUrl: AppUtil.resizeCarImage(
                      context,
                      selectedCarImage!,
                    ),
                    placeHolder: Image.asset(
                      AppImages.mainPlaceholder,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              )
            ],
          ),
          Container(
            margin: const EdgeInsetsDirectional.only(top: 4),
            child: Text(
              locale.calDailyPriceProccesingDetail,
              style: TextStyles.textSmall.copyWith(
                color: AppColors.textSubtitleColor,
              ),
              textAlign: TextAlign.start,
            ),
          )
        ],
      ),
    );
  }
}

class _NoDefaultCarWidget extends StatelessWidget {
  final User? user;
  const _NoDefaultCarWidget({
    Key? key,
    required this.user,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    return InkWell(
      child: Container(
        margin: const EdgeInsetsDirectional.only(
          start: StyleConsts.mediumMargin,
          end: StyleConsts.mediumMargin,
          top: StyleConsts.mediumMargin,
          bottom: StyleConsts.mediumMargin,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              user != null && user!.postCount != null && user!.postCount! > 0
                  ? "${locale.welcomeBackTo} ${locale.swappy} ${user?.fullName ?? ""}"
                  : locale.welcomeToSwappy,
              style: TextStyles.textMediumBold,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            Container(
              margin: const EdgeInsetsDirectional.only(top: 4, bottom: 8),
              child: Text(
                locale.calDailyPriceDetail,
                style: TextStyles.textSmall.copyWith(
                  color: AppColors.textSubtitleColor,
                ),
                textAlign: TextAlign.start,
              ),
            ),
            CustomButton(
              onTap: () {
                AppUtil.showLoading(context);
                context.read<StartAdBloc>().add(
                      GetStartAdEvent(
                        controller.getUserId,
                        2,
                      ),
                    );
              },
              title: locale.addYourCar,
              width: double.maxFinite,
              height: 42,
              margin: const EdgeInsets.all(0),
            ),
          ],
        ),
      ),
    );
  }
}

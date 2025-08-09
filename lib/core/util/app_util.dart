import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:collection/collection.dart' show IterableExtension;
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:oktoast/oktoast.dart' as ok_toast;
import 'package:rxdart/rxdart.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import '../../features/car_detail/domain/entities/ad_price.dart';
import '../../features/home/domain/entities/car_ad.dart';
import '../../features/home/presentation/bloc/ads_list_bloc.dart';
import '../../features/home/presentation/cubit/car_sort_by_cubit.dart';
import '../../features/home/presentation/cubit/default_calculate_car_cubit.dart';
import '../../features/home/presentation/cubit/filter_items_cubit.dart';
import '../../features/home/presentation/widgets/default_car_item.dart';
import '../../features/my_ads/presentation/bloc/my_ads_list_bloc.dart';
import '../../features/new_car/presentation/widgets/select_image_bottom_sheet.dart';
import '../../features/profile/domain/entities/user.dart';
import '../app_constants/app_consts.dart';
import '../colors/app_colors.dart';
import '../enums/capture_error.dart';
import '../enums/confirmation_action.dart';
import '../enums/license_status.dart';
import '../error/failures.dart';
import '../models/app_environment.dart';
import '../styles/style_consts.dart';
import '../styles/text_styles.dart';
import '../widgets/completed_bottom_sheet.dart';
import '../widgets/confirmation_bottom_sheet.dart';
import '../widgets/custom_loading_widget.dart';
import 'car_detail_util.dart';
import 'get_storage_controller.dart';
import 'time_util.dart';

class AppUtil {
  static AdPrice? getDefaultCarPrice(
    GetStorageController? controller,
    List<AdPrice>? myCars,
  ) {
    try {
      if (myCars != null && myCars.isNotEmpty) {
        return myCars.firstWhereOrNull(
          (adPrice) => adPrice.ad!.id == controller!.getDefaultCarId,
        );
      } else {
        return null;
      }
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
      return null;
    }
  }

  static EventTransformer<E> throttleDroppable<E>(
    Duration duration,
  ) {
    return (events, mapper) {
      return droppable<E>().call(events.debounceTime(duration), mapper);
    };
  }

  static String hideCreditCard(String? creditCard) {
    if (creditCard != null && creditCard.isNotEmpty) {
      return creditCard.replaceRange(0, 12, "**** **** **** ");
    } else {
      return "";
    }
  }

  static String getEnironmentName() {
    switch (Environment().config.apiUrl) {
      case "https://sdb.appfinder.link":
        return " - ${Environment.DEV}";
      case "https://ssb.appfinder.link":
        return " - ${Environment.STAGING}";
      case "https://spb.appfinder.link":
        return " - ${Environment.SPB}";
      default:
        return "";
    }
  }

  static String resizeCarImage(BuildContext context, String imageUrl) {
    final mQuery = MediaQuery.of(context).size;

    final width = mQuery.width + 100.0;
    final height = mQuery.width + 100.0;

    return "$imageUrl?w=$width,h=$height";
  }

  static String resizeProfileImage(double size, String imageUrl) {
    return "$imageUrl?w=$size,h=$size";
  }

  // Capitalize first letter of name
  static String capitalizeName(String name) {
    return name[0].toUpperCase() + name.substring(1);
  }

  static Future<bool> isIpad() async {
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    IosDeviceInfo info = await deviceInfo.iosInfo;
    if (info.name.toLowerCase().contains("ipad")) {
      return true;
    }
    return false;
  }

  static void handleAuthFailure(BuildContext context) {}

  //check when we have reached the bottom
  static bool isAtBottomOfPage(ScrollController scrollController) {
    if (!scrollController.hasClients) return false;
    final maxScroll = scrollController.position.maxScrollExtent;
    final currentScroll = scrollController.offset;
    return currentScroll >= (maxScroll * AppConsts.scrollThreshold);
  }

  static void showLoading(BuildContext context) {
    showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.2),
      builder: (context) => const CustomLoadingWidget(),
    );
  }

  static void popLoading(BuildContext context) {
    Navigator.of(context).pop();
  }

  static String formatPhoneNumber(String number) {
    if (number.length == 14) {
      return '${number.substring(0, 4)} ${number.substring(4, 8)} ${number.substring(8, 11)} ${number.substring(11, 14)}';
    } else if (number.length == 13) {
      return '${number.substring(0, 4)} ${number.substring(4, 6)} ${number.substring(6, 9)} ${number.substring(9, 13)}';
    } else {
      return number;
    }
  }

  static String getDateString(FromTo fromTo, AppLocalizations? locale) {
    if (DateUtils.isSameMonth(fromTo.from, fromTo.to)) {
      return "${fromTo.from!.day} ${locale!.to} ${fromTo.to!.day} ${TimeUtil.getMonthName(locale, fromTo.to!.month)}";
    } else {
      return "${fromTo.from!.day} ${TimeUtil.getMonthName(locale!, fromTo.from!.month)} ${locale.to} ${fromTo.to!.day} ${TimeUtil.getMonthName(locale, fromTo.to!.month)}";
    }
  }

  static Future<bool> isConnectedToInternet() async {
    final List<ConnectivityResult> connectivityResult =
        await (Connectivity().checkConnectivity());

    return !connectivityResult.contains(ConnectivityResult.none);
  }

  static getRateCount(int length) {
    if (length == 1) {
      return 1;
    } else if (length == 2) {
      return 2;
    } else if (length == 3) {
      return 3;
    } else {
      return 3;
    }
  }

  static Future<bool> onBottomSheetBackPressed() async {
    return true;
  }

  static DefaultCarItem? getDefaultCarItem(
    BuildContext context,
  ) {
    try {
      final MyAdsListState myAdsListState = BlocProvider.of<MyAdsListBloc>(
        context,
        listen: false,
      ).state;

      if (myAdsListState is MyAdsListLoaded) {
        List<CarAd> carAds = myAdsListState.myAdsList
            .where((element) => element.status != 4)
            .toList();
        final defaultCarsList = carAds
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
        Map<String, dynamic> selectedCarIndex =
            BlocProvider.of<DefaultCalculateCarCubit>(context, listen: false)
                .state;
        if (selectedCarIndex['index'] > (defaultCarsList.length - 1)) {
          return defaultCarsList.isEmpty ? null : defaultCarsList[0];
        } else {
          return defaultCarsList.isEmpty
              ? null
              : defaultCarsList[selectedCarIndex["index"]];
        }
      } else {
        return null;
      }
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
      return null;
    }
  }

  static DefaultCarItem? getDefaultCarItemWithList(
    BuildContext context,
    List<CarAd> myAdsList,
  ) {
    try {
      if (myAdsList.isNotEmpty) {
        List<CarAd> carAds =
            myAdsList.where((element) => element.status != 4).toList();
        final defaultCarsList = carAds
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
        Map<String, dynamic> selectedCarIndex =
            BlocProvider.of<DefaultCalculateCarCubit>(context, listen: false)
                .state;
        if (selectedCarIndex['index'] > (defaultCarsList.length - 1)) {
          return defaultCarsList.isEmpty ? null : defaultCarsList[0];
        } else {
          return defaultCarsList.isEmpty
              ? null
              : defaultCarsList[selectedCarIndex["index"]];
        }
      } else {
        return null;
      }
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
      return null;
    }
  }

  static int getFiltersCount(Map<String, dynamic> state) {
    if (state.containsKey("fromToDateReq")) {
      Map<String, dynamic> fromToDateReq = state["fromToDateReq"];
      if (fromToDateReq.containsKey("from") &&
          fromToDateReq.containsKey("to")) {
        if (state.containsKey("payFrom") ||
            state.containsKey("earnFrom") ||
            state.containsKey("minimumYear") ||
            state.containsKey("minimumKilometer")) {
          int count = 0;
          if (state.containsKey("payFrom")) {
            count = count + 1;
          }
          if (state.containsKey("earnFrom")) {
            count = count + 1;
          }
          if (state.containsKey("minimumYear")) {
            count = count + 1;
          }
          if (state.containsKey("minimumKilometer")) {
            count = count + 1;
          }
          return (state.length - count) + 1;
        } else {
          return state.length + 1;
        }
      } else {
        if (state.containsKey("payFrom") ||
            state.containsKey("earnFrom") ||
            state.containsKey("minimumYear") ||
            state.containsKey("minimumKilometer")) {
          int count = 0;
          if (state.containsKey("payFrom")) {
            count = count + 1;
          }
          if (state.containsKey("earnFrom")) {
            count = count + 1;
          }
          if (state.containsKey("minimumYear")) {
            count = count + 1;
          }
          if (state.containsKey("minimumKilometer")) {
            count = count + 1;
          }
          return state.length - count;
        } else {
          return state.length;
        }
      }
    } else {
      if (state.containsKey("payFrom") ||
          state.containsKey("earnFrom") ||
          state.containsKey("minimumYear") ||
          state.containsKey("minimumKilometer")) {
        int count = 0;
        if (state.containsKey("payFrom")) {
          count = count + 1;
        }
        if (state.containsKey("earnFrom")) {
          count = count + 1;
        }
        if (state.containsKey("minimumYear")) {
          count = count + 1;
        }
        if (state.containsKey("minimumKilometer")) {
          count = count + 1;
        }
        return state.length - count;
      } else {
        return state.length;
      }
    }
  }

  static Widget icon(String icon) {
    return Image.asset(
      icon,
      color: AppColors.textTitleColor,
    );
  }

  static String mapFailureToMessageError(
    AppLocalizations locale,
    Failure failure,
  ) {
    switch (failure.runtimeType) {
      case ServerFailure:
        return "${locale.serverFailure}: ${(failure as ServerFailure).errorMessage}";
      case NetworkFailure:
        return locale.noInternetConnectionError;
      case AuthFailure:
        return locale.authenticationFailed;
      default:
        return locale.unknownError;
    }
  }

  static List<CarAd> kGetMyAds(BuildContext context) {
    try {
      final myAdsListState = BlocProvider.of<MyAdsListBloc>(
        context,
        listen: false,
      ).state;

      if (myAdsListState is MyAdsListLoaded) {
        List<CarAd> carAds = myAdsListState.myAdsList
            .where((element) => element.status != 4)
            .toList();
        return carAds;
      } else {
        return [];
      }
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
      return [];
    }
  }

  static void captureException(
    dynamic throwable, {
    dynamic stackTrace,
    dynamic hint,
    ScopeCallback? withScope,
  }) {
    Sentry.captureException(
      throwable,
      stackTrace: stackTrace,
      hint: hint,
      withScope: withScope,
    );
  }

  static void showConfirmBottomSheet(
    BuildContext context, {
    required ConfirmationAction confirmationAction,
    required String title,
    required String message,
    required String yesTitle,
    required String noTitle,
    required VoidCallback yesAction,
    required VoidCallback noAction,
  }) {
    showMaterialModalBottomSheet(
      backgroundColor: Colors.transparent,
      context: context,
      builder: (context) => ConfirmationBottomSheet(
        confirmationAction: confirmationAction,
        title: title,
        message: message,
        yesTitle: yesTitle,
        noTitle: noTitle,
        yesAction: yesAction,
        noAction: noAction,
      ),
    );
  }

  static void showCompletedBottomSheet(
    BuildContext context, {
    required String title,
    required String detail,
    VoidCallback? onTap,
  }) {
    showMaterialModalBottomSheet(
      backgroundColor: Colors.transparent,
      context: context,
      builder: (context) => CompletedBottomSheet(
          title: title,
          detail: detail,
          onTap: onTap ??
              () {
                Navigator.of(context).maybePop();
              }),
    );
  }

  static bool isUserVerified(User? user) {
    return (user != null &&
        user.driverLicenseStatus != null &&
        user.driverLicenseStatus!.toInt().getLicenseStatus() ==
            LicenseStatus.accepted);
  }

  static Widget getImage(String image, double width, double height) {
    return SizedBox(
      width: width,
      height: height,
      child: Image.asset(
        image,
        fit: BoxFit.contain,
      ),
    );
  }

  static void showToast(
    String message, {
    Duration? duration,
  }) {
    ok_toast.showToastWidget(
      Material(
        color: Colors.transparent,
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: StyleConsts.mediumMargin,
            vertical: StyleConsts.margin,
          ),
          margin: const EdgeInsetsDirectional.only(
            bottom: 50,
            start: StyleConsts.margin,
            end: StyleConsts.margin,
          ),
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(kIsIOS ? 8 : 50),
          ),
          child: Text(
            message,
            style: TextStyles.textMedium.copyWith(color: Colors.white),
          ),
        ),
      ),
      position: ok_toast.ToastPosition.bottom,
      duration: duration,
    );
  }

  static void showFailureToast(BuildContext context, Failure? failure) {
    showToast(mapFailureToMessage(context, failure));
  }

  static String iosFormattedNumber(String phoneNumber) {
    return '${phoneNumber.substring(1, 4)}-${phoneNumber.substring(4, 7)}-${phoneNumber.substring(7, 10)}-${phoneNumber.substring(10, 13)}';
  }

  static void updateDefaultCar(BuildContext context, List<CarAd>? myAds) {
    if (myAds != null) {
      List<CarAd> carAds =
          myAds.where((element) => element.status != 4).toList();

      if (carAds.isEmpty) {
        return;
      }

      if (carAds.length == 1) {
        controller.updateDefaultCar(0);
        controller.updateDefaultCarId(carAds.first.id);
        controller.updateDefaultCarStatus(carAds.first.status as int?);
        context.read<DefaultCalculateCarCubit>().setSelectedIndex({
          "index": 0,
          "id": carAds.first.id,
        });
      } else {
        int lastDefaultCarIndex = carAds.indexWhere(
          (car) => car.id == controller.getDefaultCarId,
        );

        if (lastDefaultCarIndex != -1) {
          controller.updateDefaultCar(lastDefaultCarIndex);
          context.read<DefaultCalculateCarCubit>().setSelectedIndex({
            "index": lastDefaultCarIndex,
            "id": controller.getDefaultCarId,
          });
        } else {
          controller.updateDefaultCar(carAds.length - 1);
          controller.updateDefaultCarId(carAds.last.id);
          controller.updateDefaultCarStatus(carAds.last.status as int?);
          context.read<DefaultCalculateCarCubit>().setSelectedIndex({
            "index": carAds.length - 1,
            "id": carAds.last.id,
          });
        }
      }
    }
  }

  static Color getAdStateColor(num state) {
    switch (state) {
      case 0:
        return AppColors.orangeColor; // Uncomplete
      case 1:
        return AppColors.greenColor; // Published
      case 2:
        return AppColors.colorBlue; // Pending
      case 3:
        return AppColors.colorPink; // Expired
      case 4:
        return AppColors.colorRed; // Refused
      case 5:
        return AppColors.orangeColor; // Needs to change
      default:
        return AppColors.orangeColor;
    }
  }

  static String getBadgeTitle(AppLocalizations locale, num adState) {
    switch (adState) {
      case 0:
        return locale.unComplete;
      case 1:
        return locale.published;
      case 2:
        return locale.pending;
      case 3:
        return locale.expired;
      case 4:
        return locale.refused;
      case 5:
        return locale.needsToChange;
      default:
        return locale.unComplete;
    }
  }

  static String mapFailureToMessage(BuildContext context, Failure? failure) {
    if (failure != null) {
      final locale = AppLocalizations.of(context);
      switch (failure.runtimeType) {
        case ServerFailure:
          return "${locale!.serverFailure}: ${(failure as ServerFailure).errorMessage}";
        case NetworkFailure:
          return locale!.noInternetConnectionError;
        case AuthFailure:
          return locale!.authenticationFailed;
        default:
          return locale!.unknownError;
      }
    } else {
      return "";
    }
  }

  static String captureErrorMessage(
      BuildContext context, CaptureError captureError) {
    switch (captureError) {
      case CaptureError.operationCancelled:
        return AppLocalizations.of(context)!.operationCancelled;
      case CaptureError.unknownError:
        return AppLocalizations.of(context)!.unknownError;
      case CaptureError.videoIsMoreThan60Seconds:
        return AppLocalizations.of(context)!.videoLengthIsMoreThan60Seconds;
      case CaptureError.videoShouldBeLandscape:
        return AppLocalizations.of(context)!.videoOrientationShouldBeLandscape;
      case CaptureError.photoAccessDenied:
        return AppLocalizations.of(context)!.galleryAccessDenied;
      case CaptureError.fileSizeTooLarge:
        return AppLocalizations.of(context)!.fileSizeIsTooLarge;
      case CaptureError.uploadFailed:
        return AppLocalizations.of(context)!.failedToUploadPicture;
      default:
        return '';
    }
  }

  static void showPictureDialog({
    required BuildContext context,
    required String title,
    required VoidCallback onCameraTap,
    required VoidCallback onGalleryTap,
    VoidCallback? onDeleteTap,
  }) {
    showMaterialModalBottomSheet(
      backgroundColor: Colors.transparent,
      context: context,
      builder: (context) => SelectImageBottomSheet(
        title: title,
        onTakePictureTap: onCameraTap,
        onFromGalleryTap: onGalleryTap,
        onDeleteTap: onDeleteTap,
      ),
    );
  }

  static void getAds(BuildContext context, {bool nextPage = false}) {
    Map<String, dynamic> filterItems = context.read<FilterItemsCubit>().state;
    BlocProvider.of<AdsListBloc>(
      context,
      listen: false,
    ).add(
      nextPage
          ? GetNextAdsListEvent(
              controller.getUserId,
              filterItems,
              controller.getDefaultCarId,
              CarDetailUtil.getSortCode(
                BlocProvider.of<CarSortByCubit>(context, listen: false).state,
              ),
            )
          : GetAdsListEvent(
              controller.getUserId,
              filterItems,
              controller.getDefaultCarId,
              CarDetailUtil.getSortCode(
                BlocProvider.of<CarSortByCubit>(context, listen: false).state,
              ),
            ),
    );
    if (!nextPage) {
      BlocProvider.of<MyAdsListBloc>(context, listen: false).add(
        GetMyAdsListEvent(
          controller.getUserId,
        ),
      );
    }
  }
}

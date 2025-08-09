import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:geolocator/geolocator.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:swappy/core/app_constants/app_consts.dart';
import 'package:swappy/core/util/get_storage_controller.dart';

import '../../../../core/enums/location_picker_type.dart';
import '../../../../core/util/app_util.dart';
import '../../../swap_detail/presentation/bloc/location_operation_bloc.dart';
import '../bloc/user_address_bloc.dart';
import '../widgets/confirm_location_bottom_sheet.dart';
import 'pick_location_page.ui.dart';

class PickLocationPage extends StatefulWidget {
  static const String routeName = '/pickLocation';

  const PickLocationPage({Key? key}) : super(key: key);

  @override
  State<PickLocationPage> createState() => PickLocationPageController();
}

class PickLocationPageController extends State<PickLocationPage> {
  late UserAddressBloc _userAddressBloc;

  double longitude = AppConsts.mapCenter.longitude;

  double latitude = AppConsts.mapCenter.latitude;

  @override
  void initState() {
    super.initState();
    _getLocationPermission();
  }

  Future<void> _getLocationPermission() async {
    try {
      bool serviceEnabled;
      LocationPermission permission;

      permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          debugPrint("Location permissions are denied");
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        debugPrint("Location permissions are denied forever");
        return;
      }

      serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        // TODO: Translation not dynamic
        AppUtil.showToast(
          controller.getLanguage == "en"
              ? "Please enable your GPS location services for locating you on the map."
              : "Vänligen aktivera dina GPS-positionstjänster för att hitta dig på kartan.",
          duration: const Duration(seconds: 5),
        );
        await Geolocator.getCurrentPosition();
        return;
      }
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }

  @override
  void dispose() {
    super.dispose();
  }

  AppLocalizations? locale;
  Map<String, dynamic>? data;
  LocationPickerType? locType;
  String? userId;
  String? receiverUserId;
  String? swapId;

  @override
  Widget build(BuildContext context) {
    _initData(context);
    return PickLocationPageView(this);
  }

  void _initData(BuildContext context) {
    data = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>?;
    locType = data!["locType"];
    userId = data!['userId'];
    receiverUserId = data!['receiverUserId'];
    swapId = data!['swapId'];

    locale = AppLocalizations.of(context)!;
    _userAddressBloc = BlocProvider.of<UserAddressBloc>(
      context,
      listen: false,
    );
  }

  void onSelectTap() {
    _userAddressBloc.add(GetAddressByLatAndLongEvent(
      latitude.toString(),
      longitude.toString(),
    ));
  }

  void onCameraMove(position) {
    longitude = position.target.longitude;
    latitude = position.target.latitude;
  }

  void locationOperationStateHandler(
      BuildContext context, LocationOperationState locState) {
    if (locState is LocationOperationError) {
      var msg = AppUtil.mapFailureToMessage(context, locState.failure!);
      AppUtil.showToast(
        msg,
      );
    }

    if (locState is ChangeLocationLoaded) {
      AppUtil.popLoading(context);
      Navigator.pop(context);
    }
  }

  void userAddressStateHandler(BuildContext context, UserAddressState state) {
    if (state is UserAddressLoaded) {
      if (locType == LocationPickerType.setNewAdLocation) {
        showMaterialModalBottomSheet(
          backgroundColor: Colors.transparent,
          context: context,
          builder: (context) => ConfirmLocationBottomSheet(
            address: state.userAddress.results!.isNotEmpty
                ? state.userAddress.results![0].formattedAddress
                : "",
            locationPickerType: locType,
            latitude: state.userAddress.results!.isNotEmpty
                ? state.userAddress.results![0].geometry!.location!.lat
                : 0.0,
            longitude: state.userAddress.results!.isNotEmpty
                ? state.userAddress.results![0].geometry!.location!.lng
                : 0.0,
            senderUserId: userId,
            swapId: swapId,
          ),
        );
      } else if (locType == LocationPickerType.changePickupAndReturnLocation) {
        showMaterialModalBottomSheet(
          backgroundColor: Colors.transparent,
          context: context,
          builder: (context) => ConfirmLocationBottomSheet(
            address: state.userAddress.results!.isNotEmpty
                ? state.userAddress.results![0].formattedAddress
                : "",
            locationPickerType: locType,
            latitude: state.userAddress.results!.isNotEmpty
                ? state.userAddress.results![0].geometry!.location!.lat
                : 0.0,
            longitude: state.userAddress.results!.isNotEmpty
                ? state.userAddress.results![0].geometry!.location!.lng
                : 0.0,
            senderUserId: userId,
            receiverUserId: receiverUserId,
            swapId: swapId,
          ),
        );
      }
    }

    if (state is UserAddressError) {
      AppUtil.showFailureToast(context, state.failure);
    }
  }
}

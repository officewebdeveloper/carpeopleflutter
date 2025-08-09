import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/enums/license_status.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../presentation/bloc/get_user_info_bloc.dart';
import '../../presentation/cubit/update_driver_license_cubit.dart';
import '../entities/user.dart';

class DriverLicenseUtil {
  static void handleDriverLicenseState(context, dlState) {
    if (dlState is UpdateDriverLicenseError) {
      AppUtil.showToast(
        AppUtil.captureErrorMessage(context, dlState.captureError),
      );
    }

    if (dlState is UpdateDriverLicenseLoaded) {
      updateDriverLicense(context);
    }
  }

  static void updateDriverLicense(BuildContext context) {
    getUserInfo(context);
  }

  static void onDriversLicenseTapped(BuildContext context, String title) {
    try {
      AppUtil.showPictureDialog(
        context: context,
        title: title,
        onCameraTap: () {
          Navigator.pop(context);
          context.read<UpdateDriverLicenseCubit>().takeDriversLicensePicture(
                context,
                ImageSource.camera,
                controller.getUserId,
              );
        },
        onGalleryTap: () {
          Navigator.pop(context);
          context.read<UpdateDriverLicenseCubit>().takeDriversLicensePicture(
                context,
                ImageSource.gallery,
                controller.getUserId,
              );
        },
      );
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }

  static void getUserInfo(BuildContext context) {
    context.read<GetUserInfoBloc>().add(
          GetUserInfoByIdEvent(
            controller.getUserId,
          ),
        );
  }

  static bool hasNotUploaded(User? user) =>
      user!.driverLicenseStatus == null ||
      (user.driverLicenseStatus != null &&
          user.driverLicenseStatus!.toInt().getLicenseStatus().isRefused);
}

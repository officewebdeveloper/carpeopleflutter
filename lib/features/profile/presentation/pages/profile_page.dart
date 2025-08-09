import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

import '../../../../core/enums/capture_error.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/util/firebase_util.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../../login/presentation/cubit/phone_login_step_cubit.dart';
import '../../../login/presentation/pages/phone_login_page.dart';
import '../../../nav_manager/presentation/cubit/nav_manager_cubit.dart';
import '../../../new_car/presentation/widgets/select_image_bottom_sheet.dart';
import '../../../payment/presentation/bloc/cards_bloc.dart';
import '../../../payment/presentation/pages/withdraw_page.dart';
import '../../domain/entities/user.dart';
import '../bloc/get_user_info_bloc.dart';
import '../bloc/update_user_image_bloc.dart';
import '../cubit/edit_profile_image_cubit.dart';
import '../cubit/update_profile_cubit.dart';
import 'profile_page.ui.dart';
import 'view_profile_page.dart';

// ignore: must_be_immutable
class ProfilePage extends StatefulWidget {
  const ProfilePage({Key? key}) : super(key: key);

  @override
  ProfilePageController createState() => ProfilePageController();
}

class ProfilePageController extends State<ProfilePage>
    with AutomaticKeepAliveClientMixin {
  GetStorageController? controller;
  AppLocalizations? locale;
  late UpdateUserImageBloc updateUserImageBloc;
  Uint8List? profilePicture;

  @override
  void initState() {
    super.initState();
    _initComponent();
  }

  void _initComponent() {
    controller = Get.put(GetStorageController());
    Future.delayed(Duration.zero, () {
      updateUserImageBloc = BlocProvider.of<UpdateUserImageBloc>(
        context,
        listen: false,
      );
      BlocProvider.of<CardsBloc>(
        context,
        listen: false,
      ).add(GetCardsEvent(
        controller!.getUserId,
      ));
    });
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    locale = AppLocalizations.of(context);
    return ProfilePageView(this);
  }

  void refreshUser(BuildContext context) {
    context.read<GetUserInfoBloc>().add(
          GetUserInfoByIdEvent(
            controller!.getUserId,
          ),
        );
  }

  void userInfoStateHandler(context, state) {
    if (state is GetUserInfoLoaded) {
      if (state.user.status == 0) {
        try {
          AppUtil.showToast(
            locale!.youAreBannedFromSwappy,
          );
          controller!.updateIsLoggedIn(false);
          context.read<NavManagerCubit>().changePage(0);
          context.read<PhoneLoginStepCubit>().setStep(1);
          Navigator.of(context).pushNamedAndRemoveUntil(
            PhoneLoginPage.routeName,
            (Route<dynamic> route) => false,
          );
        } catch (e, s) {
          AppUtil.captureException(e, stackTrace: s);
        }
      } else {
        updateUserInfo(state.user);
      }
    }
  }

  void previewProfile() {
    Navigator.of(context).pushNamed(
      ViewProfilePage.routeName,
      arguments: User(
        accountBalance: controller!.getAccountBalance,
        accountBalanceFormatted: "",
        bio: controller!.getBio,
        created: null,
        email: controller!.getEmail,
        fullName: controller!.getFullName,
        id: controller!.getUserId,
        firebaseUID: controller!.getFirebaseUID,
        phoneNumber: controller!.getFullName,
        profileImageAddress: controller!.getImageAddress,
        status: null,
        postCount: 0,
        score: controller!.getRoundedScore,
        driverLicenseStatus: controller!.getLicenseStatus,
        callAllowed: controller!.getCallAllowed,
        iAmOnSwappyFor: controller!.getIAmOnSwappyFor,
        rule: controller!.getUserRules,
        age: 0,
        driverLicense: null,
        favoriteCars: controller!.getFavoriteCars,
        numberOfSwappedCars: controller!.getNumberOfSwappedCars,
        updated: null,
      ),
    );
  }

  void profileImageStateHandler(context, state) {
    if (state is EditProfileImageError) {
      AppUtil.showToast(
        _errorMessage(context, state.captureError),
      );
    }

    if (state is EditProfileImageLoaded) {
      try {
        if (state.from == 1) {
          AppUtil.showToast(
              AppLocalizations.of(context)!.updatingProfilePictrue);
          updateUserImageBloc.add(
            PatchUpdateUserImageEvent(
              controller!.getUserId,
              state.file,
              1,
            ),
          );
          context.read<EditProfileImageCubit>().setLoading();
        }
      } catch (e, s) {
        AppUtil.captureException(e, stackTrace: s);
      }
    }
  }

  void userImageStateHandler(context, state) {
    if (state is UpdateUserImageError) {
      context.read<EditProfileImageCubit>().deletePicture();

      AppUtil.showFailureToast(
        context,
        state.failure,
      );
    }

    if (state is UpdateUserImageLoaded) {
      if (state.from == 1) {
        try {
          AppUtil.showToast(
            locale!.updatedProfilePictrue,
          );
          final User user = state.user;
          updateUserInfo(user);
          FirebaseUtil.updateUserDataInFirebase();
          context.read<EditProfileImageCubit>().updateProfileImage();
          context.read<UpdateProfileCubit>().toggle();
        } catch (e, s) {
          AppUtil.captureException(e, stackTrace: s);
        }
      }
    }
  }

  void onEditProfileImageTap() {
    try {
      if (profilePicture != null) {
        _showPictureDialog(
          context: context,
          title: locale!.changePhoto,
          onCameraTap: () {
            Navigator.of(context).pop();
            context.read<EditProfileImageCubit>().takeProfilePicture(
                context, ImageSource.camera, profilePicture, 1);
          },
          onGalleryTap: () {
            Navigator.of(context).pop();
            context.read<EditProfileImageCubit>().takeProfilePicture(
                context, ImageSource.gallery, profilePicture, 1);
          },
        );
      } else {
        _showPictureDialog(
            context: context,
            title: locale!.takePhoto,
            onCameraTap: () {
              Navigator.of(context).pop();
              context.read<EditProfileImageCubit>().takeProfilePicture(
                  context, ImageSource.camera, profilePicture, 1);
            },
            onGalleryTap: () {
              Navigator.of(context).pop();
              context.read<EditProfileImageCubit>().takeProfilePicture(
                  context, ImageSource.gallery, profilePicture, 1);
            });
      }
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }

  void _showPictureDialog({
    required BuildContext context,
    required String title,
    required VoidCallback onCameraTap,
    required VoidCallback onGalleryTap,
  }) {
    try {
      showMaterialModalBottomSheet(
        backgroundColor: Colors.transparent,
        context: context,
        builder: (context) => SelectImageBottomSheet(
          title: title,
          onTakePictureTap: onCameraTap,
          onFromGalleryTap: onGalleryTap,
          cameraTitle: locale!.takePhoto,
          galleryTitle: locale!.choosePhoto,
        ),
      );
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }

  String _errorMessage(BuildContext context, CaptureError captureError) {
    switch (captureError) {
      case CaptureError.operationCancelled:
        return AppLocalizations.of(context)!.operationCancelled;
      case CaptureError.unknownError:
        return AppLocalizations.of(context)!.unknownError;
      case CaptureError.videoIsMoreThan60Seconds:
        return AppLocalizations.of(context)!.videoLengthIsMoreThan60Seconds;
      case CaptureError.videoShouldBeLandscape:
        return AppLocalizations.of(context)!.videoOrientationShouldBeLandscape;
      default:
        return '';
    }
  }

  updateProfileImage(Uint8List? image) {
    profilePicture = image;
  }

  @override
  bool get wantKeepAlive => true;

  void updateUserInfo(User user) {
    controller!.updateUserInfo(
      user: user,
    );
  }

  void onLoginTap() {
    Navigator.pushNamed(context, PhoneLoginPage.routeName);
  }

  void goToWithdrawPage() {
    Navigator.of(context).pushNamed(WithdrawPage.routeName);
  }
}

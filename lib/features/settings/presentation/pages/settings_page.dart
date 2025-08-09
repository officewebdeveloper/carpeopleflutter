// ignore_for_file: use_build_context_synchronously

import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:swappy/features/settings/presentation/widgets/change_url_bottom_sheet.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/enums/capture_error.dart';
import '../../../../core/enums/confirmation_action.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/util/currency_format.dart';
import '../../../../core/util/firebase_util.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../../car_detail/presentation/pages/car_classes_page.dart';
import '../../../login/presentation/cubit/phone_login_step_cubit.dart';
import '../../../login/presentation/pages/phone_login_page.dart';
import '../../../nav_manager/presentation/cubit/nav_manager_cubit.dart';
import '../../../new_car/presentation/widgets/select_image_bottom_sheet.dart';
import '../../../payment/presentation/bloc/cards_bloc.dart';
import '../../../payment/presentation/pages/withdraw_page.dart';
import '../../../profile/presentation/bloc/get_user_info_bloc.dart';
import '../../../profile/presentation/bloc/update_user_image_bloc.dart';
import '../../../profile/presentation/cubit/edit_profile_image_cubit.dart';
import '../../../profile/presentation/cubit/update_profile_cubit.dart';
import '../../../support/presentation/pages/support_page.dart';
import '../widgets/select_language_bottom_sheet.dart';
import 'faq_page.dart';
import 'privacy_policy_page.dart';
import 'settings_page.ui.dart';
import 'terms_and_conditions_page.dart';

class SettingsPage extends StatefulWidget {
  static const String routeName = '/settings';

  const SettingsPage({Key? key}) : super(key: key);

  @override
  State<SettingsPage> createState() => SettingsPageController();
}

class SettingsPageController extends State<SettingsPage> {
  Uint8List? profilePicture;
  AppLocalizations? locale;
  late UpdateUserImageBloc updateUserImageBloc;

  GetStorageController? controller;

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
    locale = AppLocalizations.of(context);

    return SettingsPageView(this);
  }

  void goToCarClassesPage() {
    Navigator.of(context).pushNamed(CarClassesPage.routeName);
  }

  void goToTermsPage() {
    Navigator.of(context).pushNamed(TermsAndConditionsPage.routeName);
  }

  void goToPrivacyPolicyPage() {
    Navigator.of(context).pushNamed(PrivacyPolicyPage.routeName);
  }

  void goToSupportPage() {
    Navigator.of(context).pushNamed(SupportPage.routeName);
  }

  void goToFaqPage() {
    Navigator.of(context).pushNamed(FaqPage.routeName);
  }

  void onLanguageTap() {
    try {
      showMaterialModalBottomSheet(
        backgroundColor: Colors.transparent,
        context: context,
        builder: (context) => const SelectLanguageBottomSheet(),
      );
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }

  void onSignOutTap() {
    try {
      AppUtil.showConfirmBottomSheet(
        context,
        confirmationAction: ConfirmationAction.delete,
        title: locale!.signOut,
        message: locale!.doYouReallyWantToSignout,
        yesTitle: locale!.signOut,
        noTitle: locale!.back,
        yesAction: () async {
          await FirebaseUtil.removeCurrentFcmToken();
          FirebaseUtil.auth.signOut();
          controller!.updateIsLoggedIn(false);
          controller!.updateFcmToken("");
          context.read<NavManagerCubit>().changePage(0);
          context.read<PhoneLoginStepCubit>().setStep(1);
          Navigator.of(context).pushNamedAndRemoveUntil(
              PhoneLoginPage.routeName, (Route<dynamic> route) => false);
        },
        noAction: () {},
      );
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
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
                context, ImageSource.camera, profilePicture, 2);
          },
          onGalleryTap: () {
            Navigator.of(context).pop();
            context.read<EditProfileImageCubit>().takeProfilePicture(
                context, ImageSource.gallery, profilePicture, 2);
          },
        );
      } else {
        _showPictureDialog(
            context: context,
            title: locale!.takePhoto,
            onCameraTap: () {
              Navigator.of(context).pop();
              context.read<EditProfileImageCubit>().takeProfilePicture(
                  context, ImageSource.camera, profilePicture, 2);
            },
            onGalleryTap: () {
              Navigator.of(context).pop();
              context.read<EditProfileImageCubit>().takeProfilePicture(
                  context, ImageSource.gallery, profilePicture, 2);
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

  void userInfoStateHandler(BuildContext context, GetUserInfoState state) {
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
      }
    }
  }

  void userImageStateHandler(BuildContext context, UpdateUserImageState state) {
    if (state is UpdateUserImageError) {
      context.read<EditProfileImageCubit>().deletePicture();

      AppUtil.showFailureToast(
        context,
        state.failure,
      );
    }

    if (state is UpdateUserImageLoaded) {
      if (state.from == 2) {
        try {
          AppUtil.showToast(
            locale!.updatedProfilePictrue,
          );
          controller!.updateUserInfo(user: state.user);
          FirebaseUtil.updateUserDataInFirebase();
          context.read<EditProfileImageCubit>().updateProfileImage();
          context.read<UpdateProfileCubit>().toggle();
        } catch (e, s) {
          AppUtil.captureException(e, stackTrace: s);
        }
      }
    }
  }

  void profileImageStateHandler(
      BuildContext context, EditProfileImageState state) {
    if (state is EditProfileImageError) {
      AppUtil.showToast(
        _errorMessage(context, state.captureError),
      );
    }

    if (state is EditProfileImageLoaded) {
      if (state.from == 2) {
        try {
          AppUtil.showToast(
              AppLocalizations.of(context)!.updatingProfilePictrue);
          updateUserImageBloc.add(
            PatchUpdateUserImageEvent(
              controller!.getUserId,
              state.file,
              2,
            ),
          );
          context.read<EditProfileImageCubit>().setLoading();
        } catch (e, s) {
          AppUtil.captureException(e, stackTrace: s);
        }
      }
    }
  }

  updateProfileImage(Uint8List? image) {
    profilePicture = image;
  }

  void goToWithdrawPage() {
    Navigator.pushNamed(context, WithdrawPage.routeName);
  }

  void changeUrl() {
    showModalBottomSheet<String>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => const ChangeUrlBottomSheet(),
    ).then((value) {
      if (value != null && value.isNotEmpty) {
        controller!.updateApiUrl(value);
        AppUtil.showToast(
          "Please reopen the application for changes to effect",
        );
      }
    });
  }
}

class SettingWalletBalanceCard extends StatelessWidget {
  const SettingWalletBalanceCard({
    Key? key,
    required AppLocalizations? locale,
    required this.controller,
    required this.goToWithdrawPage,
  })  : _locale = locale,
        super(key: key);

  final AppLocalizations? _locale;
  final GetStorageController controller;
  final VoidCallback goToWithdrawPage;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: goToWithdrawPage,
      child: Container(
        width: double.infinity,
        margin: const EdgeInsetsDirectional.only(
          start: StyleConsts.margin,
          end: StyleConsts.margin,
          top: StyleConsts.margin,
        ),
        decoration: StyleConsts.universalDecoration,
        height: 54,
        child: Row(
          children: <Widget>[
            const SizedBox(width: StyleConsts.mediumMargin),
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Text(
                    _locale!.wallet,
                    style: TextStyles.textMediumBold.copyWith(
                      color: AppColors.textSubtitleColor,
                    ),
                  ),
                  Text(
                    '${_locale!.currency} ${addSpaces(controller.getAccountBalance)}',
                    style: TextStyles.textSmallBold
                        .copyWith(color: AppColors.accentColor),
                  )
                ],
              ),
            ),
            const SizedBox(width: StyleConsts.mediumMargin),
          ],
        ),
      ),
    );
  }
}

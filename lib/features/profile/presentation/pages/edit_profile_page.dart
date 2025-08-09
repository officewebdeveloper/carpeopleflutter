import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

import '../../../../core/util/app_util.dart';
import '../../../../core/util/firebase_util.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../../new_car/presentation/widgets/select_image_bottom_sheet.dart';
import '../bloc/edit_user_info_bloc.dart';
import '../bloc/get_user_info_bloc.dart';
import '../bloc/update_user_image_bloc.dart';
import '../cubit/edit_profile_image_cubit.dart';
import '../cubit/update_profile_cubit.dart';
import 'edit_profile_page.ui.dart';

class EditProfilePage extends StatefulWidget {
  static const String routeName = '/editProfile';

  const EditProfilePage({Key? key}) : super(key: key);

  @override
  EditProfilePageController createState() => EditProfilePageController();
}

class EditProfilePageController extends State<EditProfilePage> {
  Uint8List? profilePicture;

  late EditUserInfoBloc editUserInfoBloc;

  AppLocalizations? locale;
  bool allowCalls = true;

  GetStorageController? controller;

  late UpdateUserImageBloc updateUserImageBloc;
  final formKey = GlobalKey<FormBuilderState>();

  @override
  void initState() {
    super.initState();
    _initComponent();
  }

  void _initComponent() {
    controller = Get.put(GetStorageController());

    allowCalls = controller!.getCallAllowed;

    Future.delayed(Duration.zero, () {
      getUser();
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _initData(context);
    return EditProfilePageView(this);
  }

  void _initData(BuildContext context) {
    locale = AppLocalizations.of(context);
    editUserInfoBloc = BlocProvider.of<EditUserInfoBloc>(
      context,
      listen: false,
    );

    updateUserImageBloc = BlocProvider.of<UpdateUserImageBloc>(
      context,
      listen: false,
    );
  }

  void getUser() {
    context.read<GetUserInfoBloc>().add(
          GetUserInfoByIdEvent(
            controller!.getUserId,
          ),
        );
  }

  void onSaveTap() {
    try {
      formKey.currentState!.save();
      if (formKey.currentState!.validate()) {
        String fullName =
            (formKey.currentState!.fields['fullName']!.value as String).trim();
        String email = (formKey.currentState!.fields['email']!.value as String)
            .trim()
            .toLowerCase();

        String bio =
            (formKey.currentState!.fields['bio']!.value as String).trim();
        String favoriteCars =
            (formKey.currentState!.fields['favoriteCars']!.value as String)
                .trim();
        String iAmOnSwappyFor =
            (formKey.currentState!.fields['iAmOnSwappyFor']!.value as String)
                .trim();
        String rules =
            (formKey.currentState!.fields['rules']!.value as String).trim();
        //print("isCHecked: " + _isChecked.toString());
        FocusManager.instance.primaryFocus?.unfocus();
        if (bio != controller!.getBio ||
            email.toLowerCase() != controller!.getEmail ||
            fullName != controller!.getFullName ||
            iAmOnSwappyFor != controller!.getIAmOnSwappyFor ||
            rules != controller!.getUserRules ||
            favoriteCars != controller!.getFavoriteCars ||
            allowCalls != controller!.getCallAllowed) {
          AppUtil.showLoading(context);
          editUserInfoBloc.add(
            PutEditUserInfoEvent(
              controller!.getUserId,
              bio,
              email,
              AppUtil.capitalizeName(fullName),
              controller!.getPhoneNumber,
              allowCalls,
              iAmOnSwappyFor,
              rules,
              favoriteCars,
            ),
          );
        } else {
          Navigator.of(context).pop();
        }
      }
    } catch (e, s) {
      // TODO: Remove toast
      AppUtil.showToast(e.toString());
      AppUtil.captureException(e, stackTrace: s);
    }
  }

  void updateAllowCalls() {
    setState(() {
      allowCalls = !allowCalls;
    });
  }

  void updateProfileImage(Uint8List? image) {
    profilePicture = image;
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

  void editUserInfoStateHandler(BuildContext context, EditUserInfoState state) {
    if (state is EditUserInfoError) {
      Navigator.of(context).pop();
      AppUtil.showFailureToast(context, state.failure);
    }

    if (state is EditUserInfoLoaded) {
      try {
        Navigator.of(context).pop();
        controller!.updateIsLoggedIn(true);
        controller!.updateUserInfo(user: state.user);

        FirebaseUtil.updateUserDataInFirebase();

        context.read<UpdateProfileCubit>().toggle();
        Navigator.of(context).pop();
      } catch (e, s) {
        AppUtil.captureException(e, stackTrace: s);
      }
    }
  }

  void updatUserImageState(BuildContext context, UpdateUserImageState state) {
    if (state is UpdateUserImageError) {
      context.read<EditProfileImageCubit>().deletePicture();

      // print(state.errorMessage);
      AppUtil.showFailureToast(
        context,
        state.failure,
      );
    }

    if (state is UpdateUserImageLoaded) {
      if (state.from == 0) {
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

  void editProfileImageState(
      BuildContext context, EditProfileImageState state) {
    if (state is EditProfileImageError) {
      AppUtil.showToast(
        AppUtil.captureErrorMessage(context, state.captureError),
      );
    }

    if (state is EditProfileImageLoaded) {
      if (state.from == 0) {
        AppUtil.showToast(locale!.updatingProfilePictrue);
        updateUserImageBloc.add(
          PatchUpdateUserImageEvent(
            controller!.getUserId,
            state.file,
            0,
          ),
        );
        context.read<EditProfileImageCubit>().setLoading();
      }
    }
  }

  void onEditImageTap() {
    try {
      if (profilePicture != null) {
        _showPictureDialog(
          context: context,
          title: locale!.changePhoto,
          onCameraTap: () {
            Navigator.of(context).pop();
            context.read<EditProfileImageCubit>().takeProfilePicture(
                context, ImageSource.camera, profilePicture, 0);
          },
          onGalleryTap: () {
            Navigator.of(context).pop();
            context.read<EditProfileImageCubit>().takeProfilePicture(
                context, ImageSource.gallery, profilePicture, 0);
          },
        );
      } else {
        _showPictureDialog(
            context: context,
            title: locale!.takePhoto,
            onCameraTap: () {
              Navigator.of(context).pop();
              context.read<EditProfileImageCubit>().takeProfilePicture(
                  context, ImageSource.camera, profilePicture, 0);
            },
            onGalleryTap: () {
              Navigator.of(context).pop();
              context.read<EditProfileImageCubit>().takeProfilePicture(
                  context, ImageSource.gallery, profilePicture, 0);
            });
      }
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }
}

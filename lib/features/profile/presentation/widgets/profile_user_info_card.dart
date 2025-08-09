import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:swappy/core/util/app_util.dart';

import '../../../../core/app_constants/app_images.dart';
import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/enums/license_status.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../../../core/util/time_util.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../../../../core/widgets/custom_image.dart';
import '../../../../core/widgets/custom_rating_bar.dart';
import '../../../../core/widgets/custom_row.dart';
import '../../../../core/widgets/verified.dart';
import '../../domain/entities/user.dart';
import '../bloc/get_user_info_bloc.dart';
import '../bloc/update_user_image_bloc.dart';
import '../cubit/edit_profile_image_cubit.dart';

class ProfileUserInfoCard extends StatelessWidget {
  const ProfileUserInfoCard({
    Key? key,
    required this.controller,
    required this.userInfoStateHandler,
    required this.onEditProfileImageTap,
    required this.userImageStateHandler,
    required this.profileImageStateHandler,
    required this.updateProfileImage,
    required this.previewProfile,
  }) : super(key: key);

  final GetStorageController controller;
  final Function(BuildContext context, GetUserInfoState state)
      userInfoStateHandler;
  final VoidCallback onEditProfileImageTap;
  final Function(BuildContext context, UpdateUserImageState state)
      userImageStateHandler;
  final Function(BuildContext context, EditProfileImageState state)
      profileImageStateHandler;
  final Function(Uint8List? image) updateProfileImage;
  final VoidCallback? previewProfile;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsetsDirectional.only(
        top: StyleConsts.margin,
        start: StyleConsts.margin,
        end: StyleConsts.margin,
      ),
      decoration: StyleConsts.universalDecoration,
      child: BlocConsumer<GetUserInfoBloc, GetUserInfoState>(
        listener: userInfoStateHandler,
        builder: (context, userInfoState) {
          if (userInfoState is GetUserInfoLoaded) {
            final User user = userInfoState.user;

            controller.updateUserInfo(user: user);
            return ProfileUserInfo(
              controller: controller,
              onEditProfileImageTap: onEditProfileImageTap,
              userImageStateHandler: userImageStateHandler,
              profileImageStateHandler: profileImageStateHandler,
              updateProfileImage: updateProfileImage,
              previewProfile: previewProfile,
            );
          } else {
            return ProfileUserInfo(
              controller: controller,
              onEditProfileImageTap: onEditProfileImageTap,
              userImageStateHandler: userImageStateHandler,
              profileImageStateHandler: profileImageStateHandler,
              updateProfileImage: updateProfileImage,
              previewProfile: previewProfile,
            );
          }
        },
      ),
    );
  }
}

class ProfileUserInfo extends StatelessWidget {
  const ProfileUserInfo({
    Key? key,
    required this.controller,
    required this.onEditProfileImageTap,
    required this.userImageStateHandler,
    required this.profileImageStateHandler,
    required this.updateProfileImage,
    required this.previewProfile,
  }) : super(key: key);

  final GetStorageController controller;
  final VoidCallback onEditProfileImageTap;
  final Function(BuildContext context, UpdateUserImageState state)
      userImageStateHandler;
  final Function(BuildContext context, EditProfileImageState state)
      profileImageStateHandler;
  final Function(Uint8List? image) updateProfileImage;
  final VoidCallback? previewProfile;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsetsDirectional.only(
        top: StyleConsts.mediumMargin,
        bottom: StyleConsts.mediumMargin,
      ),
      child: BlocListener<UpdateUserImageBloc, UpdateUserImageState>(
        listener: userImageStateHandler,
        child: BlocConsumer<EditProfileImageCubit, EditProfileImageState>(
          listener: profileImageStateHandler,
          builder: (context, state) {
            Widget addOverlay = Align(
              alignment: Alignment.center,
              child: Container(
                width: double.infinity,
                height: double.infinity,
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.black.withOpacity(0.10)),
                child: Icon(
                  MdiIcons.plus,
                  size: 35,
                  color: Colors.white,
                ),
              ),
            );
            Widget child = Text(
              controller.getFullName.isNotEmpty
                  ? controller.getFullName.substring(0, 1).toUpperCase()
                  : "",
              style: const TextStyle(
                color: AppColors.accentColor,
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            );
            if (state is EditProfileImageLoading) {
              child = const SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  valueColor:
                      AlwaysStoppedAnimation<Color>(AppColors.accentColor),
                ),
              );
              addOverlay = const Offstage();
            } else if (state is EditProfileImageLoaded) {
              updateProfileImage(state.file);
              addOverlay = const Offstage();

              child = Container(
                width: 62,
                height: 62,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.black.withOpacity(0.1),
                  ),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(50.0),
                  child: Image.memory(
                    state.file!,
                    fit: BoxFit.cover,
                    height: 62,
                    width: 62,
                  ),
                ),
              );
            } else if (state is EditProfileImageDeleted) {
              updateProfileImage(null);
              child = Container(
                width: 62,
                height: 62,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.black.withOpacity(0.1),
                  ),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(50.0),
                  child: CustomImage(
                    imageUrl: AppUtil.resizeProfileImage(
                      62,
                      controller.getImageAddress,
                    ),
                    placeHolder: Image.asset(
                      AppImages.placeHolder,
                      fit: BoxFit.cover,
                      width: 62,
                      height: 62,
                    ),
                  ),
                ),
              );
            } else if (state is EditProfileImageUpdate) {
              updateProfileImage(state.file);
              addOverlay = const Offstage();

              child = Container(
                width: 62,
                height: 62,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.black.withOpacity(0.1),
                  ),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(50.0),
                  child: Image.memory(
                    state.file!,
                    fit: BoxFit.cover,
                    height: 62,
                    width: 62,
                  ),
                ),
              );
            } else {
              child = Container(
                width: 62,
                height: 62,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.black.withOpacity(0.1),
                  ),
                ),
                child: ClipOval(
                  child: CustomImage(
                    imageUrl: AppUtil.resizeProfileImage(
                      62,
                      controller.getImageAddress,
                    ),
                    placeHolder: Image.asset(
                      AppImages.placeHolder,
                      fit: BoxFit.cover,
                      width: 62,
                      height: 62,
                    ),
                  ),
                ),
              );
            }
            final hasSwappedCars = controller.getNumberOfSwappedCars > 0;
            return Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    const SizedBox(width: StyleConsts.mediumMargin),
                    GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: onEditProfileImageTap,
                      child: SizedBox(
                        width: 62,
                        child: Stack(
                          children: [
                            Container(
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                              ),
                              height: 62,
                              width: 62,
                              child: controller.getImageAddress ==
                                      '${AppUrls.cdnUrl}/files/u_img.png'
                                  ? Stack(
                                      children: [
                                        Align(
                                          alignment: Alignment.center,
                                          child: child,
                                        ),
                                        addOverlay,
                                      ],
                                    )
                                  : ClipOval(
                                      child: Center(
                                        child: child,
                                      ),
                                    ),
                            ),
                            Verified(
                              verified: controller.getLicenseStatus
                                      ?.getLicenseStatus()
                                      .isAccepted ??
                                  false,
                              iconSize: 20,
                              end: 0,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: StyleConsts.padding),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Row(
                            children: [
                              const SizedBox(width: 1),
                              Flexible(
                                child: Text(
                                  controller.getFullName,
                                  style: TextStyles.textMediumBold,
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                ),
                              ),
                              // const PreimiumAccountWidget(
                              //   isFromMyProfile: true,
                              // ),
                            ],
                          ),
                          Row(
                            children: [
                              const SizedBox(width: 1),
                              if (hasSwappedCars)
                                Text(
                                  "${controller.getNumberOfSwappedCars} ${locale!.swap}",
                                  style: TextStyles.textSmall.copyWith(
                                    color: AppColors.textSubtitleColor,
                                  ),
                                ),
                              if (hasSwappedCars)
                                Container(
                                  width: 4,
                                  height: 4,
                                  margin: const EdgeInsets.symmetric(
                                    horizontal: StyleConsts.textMargin,
                                  ),
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: AppColors.textSubtitleColor,
                                  ),
                                ),
                              Text(
                                "${locale!.joined} ${TimeUtil.getJoinTime(locale, controller.getJoinTime)}",
                                style: TextStyles.textSmall.copyWith(
                                  color: AppColors.textSubtitleColor,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          if (controller.getRoundedScore > 0)
                            CustomRatingBar(
                              rating: controller.getRoundedScore,
                              hollowColor: AppColors.starDeactiveColor,
                              filledColor: AppColors.starColor,
                              size: 12,
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(width: StyleConsts.mediumMargin),
                  ],
                ),
                if (controller.getBio.isNotEmpty && previewProfile != null)
                  Column(
                    children: [
                      const CustomDivider(
                        verticalMargin: VerticalMargin.symmetric(
                          margin: StyleConsts.padding,
                        ),
                      ),
                      CustomRow(
                        horizontalMargin: const HorizontalMargin.symmetric(
                          margin: StyleConsts.mediumMargin,
                        ),
                        child: Text(
                          controller.getBio,
                          style: TextStyles.textMedium.copyWith(
                            color: AppColors.textSubtitleColor,
                          ),
                        ),
                      )
                    ],
                  )
              ],
            );
          },
        ),
      ),
    );
  }
}

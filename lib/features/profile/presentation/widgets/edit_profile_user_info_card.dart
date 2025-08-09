import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:get/get.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:swappy/core/util/app_util.dart';

import '../../../../core/app_constants/app_images.dart';
import '../../../../core/app_constants/app_urls.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../../../core/widgets/custom_image.dart';
import '../cubit/edit_profile_image_cubit.dart';

class EditProfileUserInfoCard extends StatelessWidget {
  const EditProfileUserInfoCard({
    Key? key,
    required this.editProfileImageState,
    required this.updateProfileImage,
    required this.onEditImageTap,
  }) : super(key: key);

  final Function(BuildContext context, EditProfileImageState state)
      editProfileImageState;
  final Function(Uint8List? image) updateProfileImage;
  final VoidCallback onEditImageTap;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(GetStorageController());
    final locale = AppLocalizations.of(context);
    return Container(
      width: double.infinity,
      margin: const EdgeInsetsDirectional.only(
        start: StyleConsts.margin,
        end: StyleConsts.margin,
        top: StyleConsts.margin,
      ),
      decoration: StyleConsts.universalDecoration,
      child: SizedBox(
        height: 80,
        child: BlocConsumer<EditProfileImageCubit, EditProfileImageState>(
          listener: editProfileImageState,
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
              controller.getFullName.substring(0, 1).toUpperCase(),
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
                width: 48,
                height: 48,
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
                    height: 48,
                    width: 48,
                  ),
                ),
              );
            } else if (state is EditProfileImageDeleted) {
              updateProfileImage(null);
              child = Container(
                width: 48,
                height: 48,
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
                      48,
                      controller.getImageAddress,
                    ),
                    placeHolder: Image.asset(
                      AppImages.placeHolder,
                      fit: BoxFit.cover,
                      width: 48,
                      height: 48,
                    ),
                  ),
                ),
              );
            } else if (state is EditProfileImageUpdate) {
              updateProfileImage(state.file);
              addOverlay = const Offstage();

              child = Container(
                width: 48,
                height: 48,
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
                    height: 56,
                    width: 56,
                  ),
                ),
              );
            } else {
              child = Container(
                width: 48,
                height: 48,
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
                      48,
                      controller.getImageAddress,
                    ),
                    placeHolder: Image.asset(
                      AppImages.placeHolder,
                      fit: BoxFit.cover,
                      height: 48,
                      width: 48,
                    ),
                  ),
                ),
              );
            }
            return Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: onEditImageTap,
                borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
                child: Padding(
                  padding: const EdgeInsetsDirectional.only(
                    start: StyleConsts.mediumMargin,
                    end: StyleConsts.mediumMargin,
                  ),
                  child: Row(
                    children: <Widget>[
                      Container(
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                        ),
                        height: 48,
                        width: 48,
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
                      Container(
                        margin: const EdgeInsetsDirectional.only(
                          start: StyleConsts.padding,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              controller.getFullName,
                              style: TextStyles.textMediumBold,
                            ),
                            Container(
                              margin: const EdgeInsetsDirectional.only(top: 4),
                              child: Text(
                                controller.getImageAddress ==
                                        '${AppUrls.cdnUrl}/files/u_img.png'
                                    ? locale!.addAPicture
                                    : locale!.changeProfilePicture,
                                style: TextStyles.textSmall.copyWith(
                                  color: AppColors.textSubtitleColor,
                                ),
                              ),
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

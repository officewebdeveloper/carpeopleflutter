import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/widgets/custom_divider.dart';

class SelectImageBottomSheet extends StatelessWidget {
  final String title;
  final VoidCallback onTakePictureTap;
  final VoidCallback onFromGalleryTap;
  final VoidCallback? onDeleteTap;
  final String? cameraTitle;
  final String? galleryTitle;

  const SelectImageBottomSheet({
    Key? key,
    required this.title,
    required this.onTakePictureTap,
    required this.onFromGalleryTap,
    this.onDeleteTap,
    this.cameraTitle,
    this.galleryTitle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    return WillPopScope(
      onWillPop: AppUtil.onBottomSheetBackPressed,
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Container(
              margin: const EdgeInsets.symmetric(
                horizontal: StyleConsts.margin,
              ),
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
              ),
              child: Column(
                children: [
                  if (!kIsWeb)
                    SizedBox(
                      width: double.maxFinite,
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: onTakePictureTap,
                          borderRadius: const BorderRadius.only(
                              topLeft:
                                  Radius.circular(StyleConsts.borderRadius),
                              topRight:
                                  Radius.circular(StyleConsts.borderRadius)),
                          child: Container(
                            width: double.infinity,
                            alignment: Alignment.center,
                            margin: const EdgeInsetsDirectional.only(
                              top: StyleConsts.padding,
                              bottom: StyleConsts.padding,
                            ),
                            child: Text(
                              title == locale.takeVideo
                                  ? locale.recordVideoWithCamera
                                  : cameraTitle == null
                                      ? locale.camera
                                      : cameraTitle!,
                              style: TextStyles.textMedium,
                            ),
                          ),
                        ),
                      ),
                    ),
                  if (!kIsWeb) const CustomDivider(),
                  SizedBox(
                    width: double.maxFinite,
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: onFromGalleryTap,
                        borderRadius: title == locale.changePhoto
                            ? null
                            : kIsWeb
                                ? const BorderRadius.only(
                                    topLeft: Radius.circular(
                                        StyleConsts.borderRadius),
                                    topRight: Radius.circular(
                                      StyleConsts.borderRadius,
                                    ),
                                  )
                                : const BorderRadius.only(
                                    bottomLeft: Radius.circular(
                                        StyleConsts.borderRadius),
                                    bottomRight: Radius.circular(
                                        StyleConsts.borderRadius),
                                  ),
                        child: Container(
                          alignment: Alignment.center,
                          margin: const EdgeInsetsDirectional.only(
                            top: StyleConsts.padding,
                            bottom: StyleConsts.padding,
                          ),
                          child: Text(
                            galleryTitle == null
                                ? locale.chooseFromGallery
                                : galleryTitle!,
                            style: TextStyles.textMedium,
                          ),
                        ),
                      ),
                    ),
                  ),
                  if (title == locale.changePhoto) const CustomDivider(),
                  if (title == locale.changePhoto)
                    if (onDeleteTap != null)
                      SizedBox(
                        width: double.maxFinite,
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            onTap: onDeleteTap,
                            borderRadius: const BorderRadius.only(
                              bottomLeft:
                                  Radius.circular(StyleConsts.borderRadius),
                              bottomRight:
                                  Radius.circular(StyleConsts.borderRadius),
                            ),
                            child: Container(
                              alignment: Alignment.center,
                              margin: const EdgeInsetsDirectional.only(
                                top: StyleConsts.padding,
                                bottom: StyleConsts.padding,
                              ),
                              child: Text(
                                locale.deleteCurrentPhoto,
                                style: TextStyles.textMedium.copyWith(
                                  color: AppColors.colorRed,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                ],
              ),
            ),
            Container(
              margin: const EdgeInsetsDirectional.all(StyleConsts.margin),
              width: double.maxFinite,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
                  onTap: () {
                    Navigator.of(context).pop();
                  },
                  child: Container(
                    width: double.infinity,
                    height: StyleConsts.buttonHeight,
                    alignment: Alignment.center,
                    child: Text(
                      locale.cancel,
                      style: TextStyles.textMedium.copyWith(
                        color: AppColors.textSubtitleColor,
                      ),
                    ),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

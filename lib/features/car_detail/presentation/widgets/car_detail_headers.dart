import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:get/get.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../../../core/widgets/back_button.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../../../../core/widgets/empty_icon.dart';
import '../../../home/domain/entities/car_ad.dart';
import '../../../my_ads/data/models/tag_model.dart';
import '../bloc/bookmark_ad_bloc.dart';
import 'bookmark_widget.dart';
import 'share_icon_widget.dart';

// ignore: must_be_immutable
class CarDetailIOSNavigationBar extends StatelessWidget
    implements ObstructingPreferredSizeWidget {
  GetStorageController? controller;

  CarDetailIOSNavigationBar({
    Key? key,
    required this.carAd,
    required this.infoTag,
    required this.bookmarkAdStateHandler,
    required this.showBookmark,
  }) : super(key: key);

  final CarAd? carAd;
  final TagModel? infoTag;
  final Function(BuildContext context, BookmarkAdState state)
      bookmarkAdStateHandler;
  final bool showBookmark;

  @override
  Widget build(BuildContext context) {
    controller = Get.put(GetStorageController());
    return CupertinoNavigationBar(
      backgroundColor: Colors.white,
      automaticallyImplyLeading: false,
      leading: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomBackButton(context),
          const EmptyIcon(),
        ],
      ),
      middle: _AppBarTitle(carAd: carAd!),
      border: const Border(
        bottom: BorderSide(
          width: 1,
          color: AppColors.dividerColor,
        ),
      ),
      padding: EdgeInsetsDirectional.zero,
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (showBookmark && controller!.getUserId != carAd!.user!.id)
            BookmarkWidget(
              carAd: carAd,
              infoTag: infoTag,
              controller: controller!,
              bookmarkAdStateHandler: bookmarkAdStateHandler,
            )
          else
            const EmptyIcon(),
          ShareIconWidget(carAd: carAd)
        ],
      ),
    );
  }

  @override
  Size get preferredSize =>
      const Size.fromHeight(kMinInteractiveDimensionCupertino);

  @override
  bool shouldFullyObstruct(BuildContext context) {
    final Color backgroundColor =
        CupertinoDynamicColor.maybeResolve(Colors.white, context) ??
            CupertinoTheme.of(context).barBackgroundColor;
    return backgroundColor.alpha == 0xFF;
  }
}

class CarDetailAndroidAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const CarDetailAndroidAppBar({
    Key? key,
    required this.carAd,
    required this.infoTag,
    required this.bookmarkAdStateHandler,
    required this.controller,
    required this.showBookmark,
  }) : super(key: key);

  final CarAd? carAd;
  final TagModel? infoTag;
  final Function(BuildContext context, BookmarkAdState state)
      bookmarkAdStateHandler;
  final GetStorageController controller;
  final bool showBookmark;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: kToolbarHeight,
      child: AppBar(
        leading: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            CustomBackButton(context),
          ],
        ),
        title: _AppBarTitle(carAd: carAd!),
        centerTitle: true,
        elevation: 0,
        leadingWidth: 64,
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: CustomDivider(),
        ),
        actions: [
          if (showBookmark && controller.getUserId != carAd!.user!.id)
            BookmarkWidget(
              carAd: carAd,
              infoTag: infoTag,
              controller: controller,
              bookmarkAdStateHandler: bookmarkAdStateHandler,
            )
          else
            const EmptyIcon(),
          ShareIconWidget(carAd: carAd)
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class _AppBarTitle extends StatelessWidget {
  const _AppBarTitle({
    Key? key,
    required this.carAd,
  }) : super(key: key);

  final CarAd carAd;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        margin: EdgeInsetsDirectional.only(
          top: 4,
          start: !kIsIOS ? 4 : 0,
        ),
        width: double.infinity,
        alignment: Alignment.center,
        child: Text(
          AppLocalizations.of(context)!.carDetailTitle,
          style: TextStyles.textExtraLargeBold.copyWith(fontSize: 18),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}

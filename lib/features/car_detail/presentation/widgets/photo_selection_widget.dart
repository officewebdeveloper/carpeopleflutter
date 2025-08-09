import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:get/get.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/app_constants/app_icons.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../../../core/widgets/custom_icon.dart';
import '../cubit/car_photo_index_cubit.dart';
import 'gallery_photos_list_widget.dart';

class PhotoSelectionWidget extends StatelessWidget {
  const PhotoSelectionWidget({
    Key? key,
    required PageController? pageController,
    required Map<String, dynamic>? carPhotos,
  })  : _pageController = pageController,
        _carPhotos = carPhotos,
        super(key: key);

  final PageController? _pageController;
  final Map<String, dynamic>? _carPhotos;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xff1a1c1f).withOpacity(0.2),
      child: Column(
        children: [
          const SizedBox(height: 24),
          _PhotosNavigationWidget(
            pageController: _pageController,
            carPhotos: _carPhotos,
          ),
          const SizedBox(height: 32),
          GalleryPhotosListWidget(
            carPhotos: _carPhotos,
            pageController: _pageController,
          ),
          const SizedBox(height: StyleConsts.mediumMargin),
        ],
      ),
    );
  }
}

class _PhotosNavigationWidget extends StatelessWidget {
  const _PhotosNavigationWidget({
    Key? key,
    required PageController? pageController,
    required Map<String, dynamic>? carPhotos,
  })  : _pageController = pageController,
        _carPhotos = carPhotos,
        super(key: key);

  final PageController? _pageController;
  final Map<String, dynamic>? _carPhotos;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(GetStorageController());
    final locale = AppLocalizations.of(context)!;
    return BlocBuilder<CarPhotoIndexCubit, int>(builder: (context, state) {
      final photosLength = (_carPhotos!['carPhotos'] as List<String?>).length;
      return Row(
        children: <Widget>[
          Container(
            margin: const EdgeInsetsDirectional.only(
                start: StyleConsts.mediumMargin),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(15),
                hoverColor: state == 0 ? Colors.transparent : Colors.white70,
                onTap: state != 0
                    ? () {
                        _pageController!.previousPage(
                          duration: const Duration(
                              milliseconds: AppConsts.animationDefault),
                          curve: Curves.linear,
                        );
                      }
                    : null,
                child: Padding(
                  padding: const EdgeInsets.all(4),
                  child: Row(
                    children: <Widget>[
                      CustomIcon(
                        icon: controller.getLanguage == 'en'
                            ? AppIcons.arrowLeft
                            : AppIcons.arrowRight,
                        color: state == 0 ? Colors.transparent : Colors.white,
                        size: StyleConsts.smallIconSize,
                      ),
                      Container(
                        margin:
                            const EdgeInsetsDirectional.only(start: 4, end: 8),
                        child: Text(
                          locale.previous,
                          style: TextStyles.textSmall.copyWith(
                            color:
                                state == 0 ? Colors.transparent : Colors.white,
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '${locale.photo} ${state + 1} / $photosLength',
                  style: TextStyles.textMediumBold
                      .copyWith(color: Colors.white, fontSize: 16),
                ),
              ],
            ),
          ),
          Container(
            margin:
                const EdgeInsetsDirectional.only(end: StyleConsts.mediumMargin),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(15),
                    hoverColor: state != photosLength - 1
                        ? Colors.white70
                        : Colors.transparent,
                    onTap: state != photosLength - 1
                        ? () {
                            _pageController!.nextPage(
                              duration: const Duration(
                                  milliseconds: AppConsts.animationDefault),
                              curve: Curves.linear,
                            );
                          }
                        : null,
                    child: Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: Row(
                        children: <Widget>[
                          Container(
                            margin: const EdgeInsetsDirectional.only(
                                end: 4, start: 8),
                            child: Text(
                              locale.next,
                              style: TextStyles.textSmall.copyWith(
                                color: state != photosLength - 1
                                    ? Colors.white
                                    : Colors.transparent,
                              ),
                            ),
                          ),
                          CustomIcon(
                            icon: controller.getLanguage == 'en'
                                ? AppIcons.arrowRight
                                : AppIcons.arrowLeft,
                            color: state != photosLength - 1
                                ? Colors.white
                                : Colors.transparent,
                            size: StyleConsts.smallIconSize,
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          )
        ],
      );
    });
  }
}

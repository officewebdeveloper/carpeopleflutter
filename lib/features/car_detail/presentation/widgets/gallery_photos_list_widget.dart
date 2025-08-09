import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/app_constants/app_images.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/widgets/custom_image.dart';
import '../cubit/car_photo_index_cubit.dart';

class GalleryPhotosListWidget extends StatelessWidget {
  const GalleryPhotosListWidget({
    Key? key,
    required Map<String, dynamic>? carPhotos,
    required PageController? pageController,
  })  : _carPhotos = carPhotos,
        _pageController = pageController,
        super(key: key);

  final Map<String, dynamic>? _carPhotos;
  final PageController? _pageController;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 62,
      child: ListView.builder(
        itemCount: (_carPhotos!['carPhotos'] as List<String?>).length,
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsetsDirectional.only(
          start: 12,
          end: 12,
        ),
        itemBuilder: (context, index) => PhotoBoxWidget(
          pageController: _pageController,
          width: 96,
          image: _carPhotos!['carPhotos'][index],
          index: index,
        ),
      ),
    );
  }
}

class PhotoBoxWidget extends StatelessWidget {
  const PhotoBoxWidget({
    Key? key,
    required this.pageController,
    required this.width,
    required this.image,
    required this.index,
  }) : super(key: key);

  final PageController? pageController;
  final double width;
  final String? image;
  final int index;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        pageController!.animateToPage(
          index,
          duration: const Duration(milliseconds: AppConsts.animationDefault),
          curve: Curves.linear,
        );
      },
      child: BlocBuilder<CarPhotoIndexCubit, int>(
        builder: (context, state) => Container(
          width: width,
          height: 62,
          margin: const EdgeInsets.symmetric(
            horizontal: 4.0,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
            border: state == index
                ? Border.all(
                    color: Colors.white,
                  )
                : Border.all(
                    color: Colors.transparent,
                  ),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
            child: CustomImage(
              imageUrl: image!,
              placeHolder: Image.asset(
                AppImages.mainPlaceholder,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

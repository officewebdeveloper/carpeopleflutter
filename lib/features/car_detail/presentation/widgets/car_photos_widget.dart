import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:photo_view/photo_view.dart';
import 'package:photo_view/photo_view_gallery.dart';

import '../../../../core/widgets/custom_loading_widget.dart';
import '../cubit/car_photo_index_cubit.dart';

class CarPhotosWidget extends StatelessWidget {
  const CarPhotosWidget({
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
    return Center(
      child: ScrollConfiguration(
        behavior: _MyBehavior(),
        child: PhotoViewGallery.builder(
          pageController: _pageController,
          backgroundDecoration: const BoxDecoration(
            color: Colors.transparent,
          ),
          loadingBuilder: (context, event) {
            return const CustomLoadingWidget(pop: true);
          },
          gaplessPlayback: true,
          onPageChanged: (index) =>
              context.read<CarPhotoIndexCubit>().changeIndex(index),
          scrollPhysics: const ClampingScrollPhysics(),
          builder: (BuildContext context, int index) {
            return PhotoViewGalleryPageOptions(
              key: UniqueKey(),
              imageProvider:
                  CachedNetworkImageProvider(_carPhotos!['carPhotos'][index]),
              minScale: PhotoViewComputedScale.contained,
            );
          },
          itemCount: _carPhotos!['carPhotos'].length,
        ),
      ),
    );
  }
}

class _MyBehavior extends ScrollBehavior {
  @override
  Widget buildOverscrollIndicator(
      BuildContext context, Widget child, ScrollableDetails scrollableDetails) {
    return child;
  }
}

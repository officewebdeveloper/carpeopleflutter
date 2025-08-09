import 'package:flutter/material.dart';

import '../../../../core/widgets/adaptive_scaffold.dart';
import '../../../../core/widgets/widget_view.dart';
import '../widgets/car_photos_widget.dart';
import '../widgets/gallery_back_button_widget.dart';
import '../widgets/photo_selection_widget.dart';
import 'car_photos_page.dart';

class CarPhotosPageView
    extends WidgetView<CarPhotosPage, CarPhotosPageController> {
  const CarPhotosPageView(CarPhotosPageController state, {Key? key})
      : super(state, key: key);

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: state.onBackPressed,
      child: AdaptiveScaffold(
        appBar: null,
        cupertinoNavBar: null,
        body: Container(
          color: const Color(0xff292c31),
          child: Stack(
            children: <Widget>[
              CarPhotosWidget(
                pageController: state.pageController,
                carPhotos: state.carPhotos,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  const GalleryBackButtonWidget(),
                  PhotoSelectionWidget(
                    pageController: state.pageController,
                    carPhotos: state.carPhotos,
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}

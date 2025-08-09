import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/colors/app_colors.dart';
import '../cubit/car_photo_index_cubit.dart';
import 'car_photos_page.ui.dart';

class CarPhotosPage extends StatefulWidget {
  static const String routeName = "/carPhotos";

  const CarPhotosPage({Key? key}) : super(key: key);

  @override
  CarPhotosPageController createState() => CarPhotosPageController();
}

class CarPhotosPageController extends State<CarPhotosPage> {
  PageController? pageController;

  @override
  void initState() {
    super.initState();
    pageController = PageController();
  }

  @override
  void dispose() {
    pageController!.dispose();
    super.dispose();
  }

  Map<String, dynamic>? carPhotos;

  @override
  Widget build(BuildContext context) {
    _initData(context);
    return CarPhotosPageView(this);
  }

  void _initData(BuildContext context) {
    carPhotos =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>?;

    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: []);

    BlocProvider.of<CarPhotoIndexCubit>(
      context,
      listen: false,
    ).changeIndex(carPhotos!['index']);
    Future.delayed(const Duration(milliseconds: AppConsts.animationShort), () {
      pageController!.jumpToPage(carPhotos!['index']);
    });
  }

  Future<bool> onBackPressed() async {
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.manual,
      overlays: SystemUiOverlay.values,
    );
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      systemNavigationBarIconBrightness: Brightness.light,
      systemNavigationBarColor: AppColors.navigationBarColor,
    ));
    return true;
  }
}

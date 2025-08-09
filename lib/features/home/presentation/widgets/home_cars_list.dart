import 'package:flutter/material.dart';

import '../../../../core/styles/style_consts.dart';
import '../../../car_detail/presentation/pages/car_detail_page.dart';
import '../../domain/entities/car_ad.dart';
import 'car_item.dart';
import 'default_car_item.dart';

class HomeCarsList extends StatelessWidget {
  const HomeCarsList({
    Key? key,
    required this.cars,
    required this.defaultCarItem,
    this.topPadding = 0,
  }) : super(key: key);

  final List<CarAd> cars;
  final double topPadding;
  final DefaultCarItem? defaultCarItem;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      physics: const ScrollPhysics(),
      padding: EdgeInsetsDirectional.only(
        bottom: StyleConsts.padding,
        top: topPadding,
      ),
      shrinkWrap: true,
      itemCount: cars.length,
      itemBuilder: (context, index) => CarItem(
        carAd: cars[index],
        onItemTap: () {
          List<Object?> carObjs = [
            cars[index],
            null,
            null,
          ];
          Navigator.of(context).pushNamed(
            CarDetailPage.routeName,
            arguments: carObjs,
          );
        },
        defaultCarItem: defaultCarItem,
      ),
    );
  }
}

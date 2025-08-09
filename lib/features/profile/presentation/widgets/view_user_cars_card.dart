import 'package:flutter/material.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import '../../../../core/styles/style_consts.dart';
import '../../../../core/util/app_util.dart';
import '../../../car_detail/presentation/pages/car_detail_page.dart';
import '../../../home/domain/entities/car_ad.dart';
import '../../../home/presentation/widgets/car_item.dart';

class ViewUserCarsCard extends StatelessWidget {
  const ViewUserCarsCard({
    Key? key,
    required this.adsList,
  }) : super(key: key);

  final List<CarAd>? adsList;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsetsDirectional.only(
        top: StyleConsts.margin,
      ),
      physics: const NeverScrollableScrollPhysics(),
      itemCount: adsList!.length,
      shrinkWrap: true,
      itemBuilder: (context, index) => CarItem(
        carAd: adsList![index],
        hideDots: true,
        onItemTap: () {
          Sentry.addBreadcrumb(
            Breadcrumb(
              level: SentryLevel.info,
              message:
                  "User clicked on car ad in a profile with id: ${adsList![index].id}",
            ),
          );
          List<Object?> carObjs = [
            adsList![index],
            null,
            null,
          ];
          Navigator.of(context).pushNamed(
            CarDetailPage.routeName,
            arguments: carObjs,
          );
        },
        disableOnProfileClick: true,
        defaultCarItem: AppUtil.getDefaultCarItem(context),
        showProfile: false,
      ),
    );
  }
}

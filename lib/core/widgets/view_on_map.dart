import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../features/map/data/models/custom_lat_lng.dart';
import '../../features/map/presentation/pages/view_location_page.dart';
import '../styles/text_styles.dart';

class ViewOnMap extends StatelessWidget {
  const ViewOnMap({
    Key? key,
    required this.latLng,
  }) : super(key: key);

  final CustomLatLng latLng;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).pushNamed(
          ViewLocationPage.routeName,
          arguments: latLng,
        );
      },
      child: Text(
        AppLocalizations.of(context)!.viewOnMap,
        style: TextStyles.textButtonSmall.copyWith(
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:map_launcher/map_launcher.dart';

import '../../../../core/util/app_util.dart';
import '../../data/models/custom_lat_lng.dart';
import '../widgets/maps_bottom_sheet.dart';
import 'view_location_page.ui.dart';

class ViewLocationPage extends StatefulWidget {
  static const String routeName = '/viewLocation';

  const ViewLocationPage({Key? key}) : super(key: key);

  @override
  State<ViewLocationPage> createState() => ViewLocationPageController();
}

class ViewLocationPageController extends State<ViewLocationPage> {
  Marker? marker;
  CustomLatLng? lonLat;
  AppLocalizations? locale;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _initData(context);
    return ViewLocationPageView(this);
  }

  void _initData(BuildContext context) {
    lonLat = ModalRoute.of(context)!.settings.arguments as CustomLatLng?;
    marker = Marker(
      markerId: const MarkerId("markerOne"),
      position: LatLng(lonLat!.latitude!, lonLat!.longitude!),
    );

    locale = AppLocalizations.of(context)!;
  }

  Future<void> onStartRoutingTap() async {
    try {
      final availableMaps = await MapLauncher.installedMaps;
      if (availableMaps.isNotEmpty) {
        // ignore: use_build_context_synchronously
        showModalBottomSheet(
          context: context,
          builder: (_) => MapsBottomSheet(
            availableMaps: availableMaps,
            coordinates: Coords(
              lonLat?.latitude ?? 0.0,
              lonLat?.longitude ?? 0.0,
            ),
          ),
        );
      } else {
        AppUtil.showToast("No available maps found");
      }
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }
}

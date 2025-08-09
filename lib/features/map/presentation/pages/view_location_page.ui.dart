import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/widgets/adaptive_scaffold.dart';
import '../../../../core/widgets/android_app_bar.dart';
import '../../../../core/widgets/back_button.dart';
import '../../../../core/widgets/custom_footer.dart';
import '../../../../core/widgets/ios_navigation_bar.dart';
import '../../../../core/widgets/widget_view.dart';
import 'view_location_page.dart';

class ViewLocationPageView
    extends WidgetView<ViewLocationPage, ViewLocationPageController> {
  const ViewLocationPageView(ViewLocationPageController state, {Key? key})
      : super(state, key: key);

  @override
  Widget build(BuildContext context) {
    return AdaptiveScaffold(
      appBar: AndroidAppBar(
        title: state.locale!.returnLocation,
        leading: CustomBackButton(context),
      ),
      cupertinoNavBar: IOSNavigationBar(
        title: state.locale!.returnLocation,
        leading: CustomBackButton(context),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: !kIsWeb
                  ? GoogleMap(
                      initialCameraPosition: CameraPosition(
                        target: LatLng(
                          state.lonLat!.latitude!,
                          state.lonLat!.longitude!,
                        ),
                        zoom: AppConsts.viewLocationZoom,
                      ),
                      markers: {
                        state.marker!,
                      },
                    )
                  : const Offstage(),
            ),
            CustomFooter(
              onTap: state.onStartRoutingTap,
              title: state.locale!.startRouting,
            ),
          ],
        ),
      ),
    );
  }
}

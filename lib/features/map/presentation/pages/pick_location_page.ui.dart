import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/app_constants/app_images.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/widgets/adaptive_scaffold.dart';
import '../../../../core/widgets/android_app_bar.dart';
import '../../../../core/widgets/back_button.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../../../../core/widgets/ios_navigation_bar.dart';
import '../../../../core/widgets/widget_view.dart';
import '../../../swap_detail/presentation/bloc/location_operation_bloc.dart';
import '../bloc/user_address_bloc.dart';
import 'pick_location_page.dart';

class PickLocationPageView
    extends WidgetView<PickLocationPage, PickLocationPageController> {
  const PickLocationPageView(PickLocationPageController state, {Key? key})
      : super(state, key: key);

  @override
  Widget build(BuildContext context) {
    return AdaptiveScaffold(
      appBar: AndroidAppBar(
        title: state.locale!.pickLocation,
        leading: CustomBackButton(context),
      ),
      cupertinoNavBar: IOSNavigationBar(
        title: state.locale!.pickLocation,
        leading: CustomBackButton(context),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Stack(
                children: [
                  GoogleMap(
                    initialCameraPosition: const CameraPosition(
                      target: AppConsts.mapCenter,
                      zoom: AppConsts.pickLocationZoom,
                    ),
                    myLocationEnabled: true,
                    myLocationButtonEnabled: true,
                    mapType: MapType.normal,
                    onCameraMove: state.onCameraMove,
                  ),
                  Align(
                    alignment: Alignment.center,
                    child: SizedBox(
                      height: 80,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: 25,
                            height: 40,
                            child: Image.asset(
                              AppImages.marker,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),
            BlocListener<LocationOperationBloc, LocationOperationState>(
              listener: state.locationOperationStateHandler,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const CustomDivider(),
                  Container(
                    height: StyleConsts.footerHeight,
                    width: double.maxFinite,
                    decoration: StyleConsts.footerDecoration,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        BlocConsumer<UserAddressBloc, UserAddressState>(
                          listener: state.userAddressStateHandler,
                          builder: (context, uaState) {
                            if (uaState is UserAddressLoading) {
                              return const Center(
                                child: CircularProgressIndicator(
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    AppColors.accentColor,
                                  ),
                                ),
                              );
                            } else {
                              return CustomButton(
                                onTap: state.onSelectTap,
                                title: state.locale!.select,
                                width: double.infinity,
                                margin: const EdgeInsets.symmetric(
                                  horizontal: StyleConsts.padding,
                                  vertical: StyleConsts.padding,
                                ),
                              );
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

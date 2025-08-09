import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/app_constants/app_icons.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../../../../core/widgets/custom_icon.dart';
import '../../../../core/widgets/custom_loading_widget.dart';
import '../cubit/update_driver_license_cubit.dart';

class DriverLicenseImage extends StatelessWidget {
  const DriverLicenseImage({
    Key? key,
    required this.controller,
    required this.handleDriverLicenseState,
    required this.onDriversLicenseTapped,
  }) : super(key: key);

  final GetStorageController controller;
  final Function(BuildContext context, UpdateDriverLicenseState state)
      handleDriverLicenseState;
  final Function(String title) onDriversLicenseTapped;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context);
    return BlocConsumer<UpdateDriverLicenseCubit, UpdateDriverLicenseState>(
      listener: handleDriverLicenseState,
      builder: (context, dlState) {
        Widget child;
        if (dlState is UpdateDriverLicenseLoading) {
          child = Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              const CustomLoadingWidget(pop: true),
              const SizedBox(height: StyleConsts.margin),
              Text(
                locale!.loading,
                style: TextStyles.textSmall.copyWith(
                  color: AppColors.hintInputTextColor,
                ),
              ),
            ],
          );
        } else if (dlState is UpdateDriverLicenseLoaded) {
          return const Offstage();
        } else {
          child = _AddDriverLicenseWidget(locale: locale);
        }

        return Column(
          children: [
            const CustomDivider(
              verticalMargin: VerticalMargin.symmetric(
                margin: StyleConsts.padding,
              ),
            ),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => onDriversLicenseTapped(locale!.takePhoto),
              child: Container(
                decoration: StyleConsts.boxBorder,
                margin: const EdgeInsetsDirectional.only(
                  end: StyleConsts.mediumMargin,
                  start: StyleConsts.mediumMargin,
                ),
                height: 102,
                width: double.infinity,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
                  child: child,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _AddDriverLicenseWidget extends StatelessWidget {
  const _AddDriverLicenseWidget({
    Key? key,
    required AppLocalizations? locale,
  })  : _locale = locale,
        super(key: key);

  final AppLocalizations? _locale;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: <Widget>[
        Container(
          margin: const EdgeInsets.symmetric(
            vertical: StyleConsts.padding,
          ),
          child: const CustomIcon(
            icon: AppIcons.camera,
            color: AppColors.hintInputTextColor,
          ),
        ),
        Text(
          _locale!.addYourDriversLicense,
          style: TextStyles.textSmall.copyWith(
            color: AppColors.hintInputTextColor,
          ),
        ),
      ],
    );
  }
}

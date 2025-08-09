import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/app_constants/app_images.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../car_detail/presentation/pages/shared_car_detail_page.dart';
import '../../../login/presentation/pages/phone_login_page.dart';
import '../../../nav_manager/presentation/pages/nav_manager.dart';

class IntroCarouselStep3 extends StatelessWidget {
  const IntroCarouselStep3({
    Key? key,
    required AppLocalizations? locale,
    required String? carId,
    required bool? isLoggedIn,
  })  : _locale = locale,
        _carId = carId,
        _isLoggedIn = isLoggedIn,
        super(key: key);

  final AppLocalizations? _locale;
  final String? _carId;
  final bool? _isLoggedIn;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        Container(
          constraints: const BoxConstraints(
            maxWidth: 340,
            maxHeight: 220,
          ),
          margin: const EdgeInsets.symmetric(horizontal: StyleConsts.margin),
          child: SvgPicture.asset(
            AppImages.intro3Svg,
            width: 340,
            height: 220,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(height: 32),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              _locale!.itIs,
              style: TextStyles.textExtraLargeBold.copyWith(
                fontSize: 18,
                color: AppColors.textSubtitleColor,
                fontWeight: FontWeight.bold,
                height: 2,
              ),
              textAlign: TextAlign.center,
            ),
            Text(
              ' ${_locale!.free.toLowerCase()} ',
              style: TextStyles.textExtraLargeBold.copyWith(
                fontSize: 18,
                color: AppColors.accentColor,
                fontWeight: FontWeight.bold,
                height: 2,
              ),
            ),
            Text(
              _locale!.toJoinExclamation,
              style: TextStyles.textExtraLargeBold.copyWith(
                fontSize: 18,
                color: AppColors.textSubtitleColor,
                fontWeight: FontWeight.bold,
                height: 2,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        const SizedBox(height: StyleConsts.padding),
        Text(
          _locale!.introStepThreeDetail,
          style: TextStyles.textMedium.copyWith(
            color: AppColors.textSubtitleColor,
            height: 2,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 32),
        CustomButton(
          onTap: () {
            if (_carId == null) {
              if (_isLoggedIn == null || !_isLoggedIn!) {
                Navigator.of(context)
                    .pushReplacementNamed(PhoneLoginPage.routeName);
              } else {
                Navigator.of(context)
                    .pushReplacementNamed(NavManager.routeName);
              }
            } else {
              if (_isLoggedIn == null || !_isLoggedIn!) {
                Navigator.of(context).pushReplacementNamed(
                    PhoneLoginPage.routeName,
                    arguments: _carId);
              } else {
                Navigator.of(context).pushReplacementNamed(
                  SharedCarDetailPage.routeName,
                  arguments: _carId,
                );
              }
            }
          },
          margin: const EdgeInsetsDirectional.only(
            start: 24,
            end: 24,
          ),
          title: _locale!.okLetsStart,
          width: double.infinity,
        ),
      ],
    );
  }
}

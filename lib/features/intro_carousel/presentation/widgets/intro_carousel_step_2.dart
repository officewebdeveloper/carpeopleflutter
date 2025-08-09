import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:card_swiper/card_swiper.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/app_constants/app_images.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/widgets/custom_button.dart';

class IntroCarouselStep2 extends StatelessWidget {
  const IntroCarouselStep2({
    Key? key,
    required AppLocalizations? locale,
    required SwiperController? swiperController,
  })  : _locale = locale,
        _swiperController = swiperController,
        super(key: key);

  final AppLocalizations? _locale;
  final SwiperController? _swiperController;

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
            AppImages.intro2Svg,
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
              _locale!.builtForCar,
              style: TextStyles.textExtraLargeBold.copyWith(
                fontSize: 18,
                color: AppColors.textSubtitleColor,
                fontWeight: FontWeight.bold,
                height: 2,
              ),
              textAlign: TextAlign.center,
            ),
            Text(
              ' ${_locale!.owners}',
              style: TextStyles.textExtraLargeBold.copyWith(
                fontSize: 18,
                color: AppColors.accentColor,
                fontWeight: FontWeight.bold,
                height: 2,
              ),
            )
          ],
        ),
        const SizedBox(height: StyleConsts.padding),
        Text(
          _locale!.introStepTwoDetail,
          style: TextStyles.textMedium.copyWith(
            color: AppColors.textSubtitleColor,
            height: 2,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 32),
        CustomButton(
          onTap: () {
            _swiperController!.next();
          },
          margin: const EdgeInsetsDirectional.only(
            start: 24,
            end: 24,
          ),
          title: _locale!.gotIt,
          width: double.infinity,
        ),
      ],
    );
  }
}

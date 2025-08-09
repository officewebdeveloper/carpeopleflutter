import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/app_constants/app_images.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/currency_format.dart';
import '../../../../core/widgets/custom_card.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../../../../core/widgets/custom_row.dart';

class PaymentItems extends StatelessWidget {
  const PaymentItems({
    Key? key,
    required num? swapCost,
    required num? insuranceAndService,
    required this.context,
    required this.locale,
  })  : _swapCost = swapCost,
        _insuranceAndService = insuranceAndService,
        super(key: key);

  final num? _swapCost;
  final num? _insuranceAndService;
  final BuildContext context;
  final AppLocalizations locale;

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        Container(
          alignment: Alignment.center,
          child: Column(
            children: <Widget>[
              _PaymentInfoCard(
                swapCost: _swapCost,
                insuranceAndService: _insuranceAndService,
              ),
              _PaymentMethodCard(locale: locale),
              const SizedBox(height: StyleConsts.margin),
              CustomRow(
                horizontalMargin: const HorizontalMargin.symmetric(
                  margin: StyleConsts.margin,
                ),
                child: Container(
                  decoration: StyleConsts.universalDecoration,
                  padding: const EdgeInsets.all(StyleConsts.mediumMargin),
                  child: Text(
                    locale.paymentReminder,
                    style: TextStyles.textSmall.copyWith(
                      color: AppColors.colorRed,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: StyleConsts.mediumMargin)
            ],
          ),
        ),
      ],
    );
  }
}

class _PaymentMethodCard extends StatelessWidget {
  const _PaymentMethodCard({
    Key? key,
    required this.locale,
  }) : super(key: key);

  final AppLocalizations locale;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: StyleConsts.margin,
      ),
      child: CustomCard(
        width: double.infinity,
        topPadding: StyleConsts.mediumMargin,
        bottomPadding: StyleConsts.mediumMargin,
        topMargin: StyleConsts.margin,
        decoration: StyleConsts.universalDecoration,
        children: [
          Row(
            children: <Widget>[
              const SizedBox(width: StyleConsts.mediumMargin),
              Text(
                locale.paymentMethod,
                style: TextStyles.textMediumBold.copyWith(
                  fontSize: 16,
                ),
              ),
            ],
          ),
          const CustomDivider(
            verticalMargin: VerticalMargin.symmetric(
              margin: StyleConsts.padding,
            ),
          ),
          Row(
            children: [
              const SizedBox(width: StyleConsts.mediumMargin),
              Container(
                alignment: AlignmentDirectional.centerStart,
                height: 25,
                width: 70,
                child: Image.asset(
                  AppImages.stripeLogo,
                  height: 20,
                  width: 70,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PaymentInfoCard extends StatelessWidget {
  const _PaymentInfoCard({
    Key? key,
    required num? swapCost,
    required num? insuranceAndService,
  })  : _swapCost = swapCost,
        _insuranceAndService = insuranceAndService,
        super(key: key);

  final num? _swapCost;
  final num? _insuranceAndService;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: StyleConsts.margin),
      child: CustomCard(
        width: double.infinity,
        topPadding: StyleConsts.mediumMargin,
        bottomPadding: StyleConsts.mediumMargin,
        topMargin: StyleConsts.margin,
        decoration: StyleConsts.universalDecoration,
        children: [
          const _CardTitle(),
          const CustomDivider(
            verticalMargin: VerticalMargin.symmetric(
              margin: StyleConsts.padding,
            ),
          ),
          _CostRow(swapCost: _swapCost),
          _CommissionRow(insuranceAndService: _insuranceAndService),
          const CustomDivider(
            verticalMargin: VerticalMargin.symmetric(
              margin: StyleConsts.padding,
            ),
          ),
          _TotalCostRow(
            swapCost: _swapCost,
            insuranceAndService: _insuranceAndService,
          )
        ],
      ),
    );
  }
}

class _CardTitle extends StatelessWidget {
  const _CardTitle({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        const SizedBox(width: StyleConsts.mediumMargin),
        Text(
          AppLocalizations.of(context)!.price,
          style: TextStyles.textMediumBold.copyWith(
            fontSize: 16,
          ),
        ),
      ],
    );
  }
}

class _CostRow extends StatelessWidget {
  const _CostRow({
    Key? key,
    required num? swapCost,
  })  : _swapCost = swapCost,
        super(key: key);

  final num? _swapCost;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            const SizedBox(width: StyleConsts.mediumMargin),
            Text(
              AppLocalizations.of(context)!.swapCost,
              style: TextStyles.textMedium,
            ),
          ],
        ),
        Row(
          children: <Widget>[
            if (_swapCost! > 0)
              Text(
                '${AppLocalizations.of(context)!.currency} ${addSpaces(_swapCost)}',
                style: TextStyles.textMedium.copyWith(
                  color: AppColors.textSubtitleColor,
                ),
              )
            else
              Text(
                AppLocalizations.of(context)!.free,
                style: TextStyles.textMedium.copyWith(
                  color: AppColors.accentColor,
                ),
              ),
            const SizedBox(width: StyleConsts.mediumMargin),
          ],
        )
      ],
    );
  }
}

class _CommissionRow extends StatelessWidget {
  const _CommissionRow({
    Key? key,
    required num? insuranceAndService,
  })  : _insuranceAndService = insuranceAndService,
        super(key: key);

  final num? _insuranceAndService;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context);
    return Container(
      margin: const EdgeInsetsDirectional.only(top: StyleConsts.padding),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              const SizedBox(width: StyleConsts.mediumMargin),
              Text(
                locale!.swappyCommission,
                style: TextStyles.textMedium,
              ),
            ],
          ),
          Row(
            children: <Widget>[
              Text(
                _insuranceAndService == 0
                    ? locale.free
                    : '${locale.currency} ${addSpaces(_insuranceAndService)}',
                style: TextStyles.textMedium.copyWith(
                  color: AppColors.textSubtitleColor,
                ),
              ),
              const SizedBox(width: StyleConsts.mediumMargin),
            ],
          )
        ],
      ),
    );
  }
}

class _TotalCostRow extends StatelessWidget {
  const _TotalCostRow({
    Key? key,
    required num? swapCost,
    required num? insuranceAndService,
  })  : _swapCost = swapCost,
        _insuranceAndService = insuranceAndService,
        super(key: key);

  final num? _swapCost;
  final num? _insuranceAndService;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            const SizedBox(width: StyleConsts.mediumMargin),
            Text(
              AppLocalizations.of(context)!.totalCost,
              style: TextStyles.textMediumBold,
            ),
          ],
        ),
        Row(
          children: <Widget>[
            Text(
              '${AppLocalizations.of(context)!.currency} ${addSpaces(_swapCost! + _insuranceAndService!)}',
              style: TextStyles.textMediumBold.copyWith(
                color: AppColors.colorRed,
              ),
            ),
            const SizedBox(width: StyleConsts.mediumMargin),
          ],
        )
      ],
    );
  }
}

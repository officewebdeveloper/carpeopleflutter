import 'package:flutter/material.dart';

import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/app_util.dart';

class CardItem extends StatelessWidget {
  final String cardTitle;
  final String? cardNumber;
  final String? holderName;
  final DateTime? expirationDate;
  final Color cardColor;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;

  const CardItem({
    Key? key,
    required this.cardTitle,
    required this.cardNumber,
    required this.holderName,
    required this.expirationDate,
    required this.cardColor,
    required this.onTap,
    required this.onLongPress,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Align(
      child: GestureDetector(
        onLongPress: onLongPress,
        onTap: onTap,
        child: Container(
          width: double.infinity,
          height: (MediaQuery.of(context).size.width - 16) / 1.78,
          margin: const EdgeInsetsDirectional.only(
            bottom: StyleConsts.margin,
            start: StyleConsts.margin,
            end: StyleConsts.margin,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(StyleConsts.borderRadius),
            color: cardColor,
          ),
          child: Stack(
            children: [
              Center(
                child: Text(
                  AppUtil.hideCreditCard(cardNumber),
                  style: TextStyles.textMediumBold.copyWith(
                    color: Colors.white,
                    fontSize: 18,
                  ),
                ),
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Column(
                    children: [
                      const SizedBox(height: 22),
                      Row(
                        children: <Widget>[
                          const SizedBox(width: 26),
                          Text(
                            cardTitle,
                            style: TextStyles.textMediumBold
                                .copyWith(color: Colors.white),
                          ),
                          const SizedBox(width: 26),
                        ],
                      ),
                    ],
                  ),
                  Column(
                    children: <Widget>[
                      Row(
                        children: [
                          const SizedBox(width: 26),
                          Text(
                            holderName!,
                            style: TextStyles.textSmall
                                .copyWith(color: Colors.white),
                          ),
                        ],
                      ),
                      const SizedBox(height: 22),
                    ],
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}

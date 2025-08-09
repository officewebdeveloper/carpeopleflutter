import 'package:credit_card_type_detector/constants.dart';
import 'package:credit_card_type_detector/credit_card_type_detector.dart';
import 'package:credit_card_type_detector/models.dart';
import 'package:credit_card_validator/credit_card_validator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_row.dart';
import '../../domain/entities/credit_card.dart';
import '../cubit/select_card_cubit.dart';
import '../pages/my_cards_page.dart';
import 'card_item.dart';
import 'new_card_bottom_sheet.dart';

class SelectCardBottomSheet extends StatefulWidget {
  final List<CreditCard> cards;
  const SelectCardBottomSheet({
    Key? key,
    required this.cards,
  }) : super(key: key);

  @override
  State<SelectCardBottomSheet> createState() => _SelectCardBottomSheetState();
}

class _SelectCardBottomSheetState extends State<SelectCardBottomSheet> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;

    return WillPopScope(
      onWillPop: AppUtil.onBottomSheetBackPressed,
      child: AnimatedPadding(
        duration: const Duration(milliseconds: AppConsts.animationDefault),
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: SingleChildScrollView(
          controller: ModalScrollController.of(context),
          child: Container(
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(StyleConsts.bottomSheetRadius),
                topRight: Radius.circular(StyleConsts.bottomSheetRadius),
              ),
              color: Colors.white,
            ),
            child: SafeArea(
              top: false,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  const _Handle(),
                  SizedBox(
                    height: widget.cards.length <= 1
                        ? MediaQuery.of(context).size.height * 0.50
                        : MediaQuery.of(context).size.height * 0.70,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        _Header(locale: locale),
                        Expanded(
                          child: ListView.builder(
                            itemCount: widget.cards.length,
                            padding: const EdgeInsetsDirectional.only(
                              top: StyleConsts.margin,
                              start: StyleConsts.textMargin,
                              end: StyleConsts.textMargin,
                              bottom: StyleConsts.margin,
                            ),
                            itemBuilder: (context, index) {
                              final CreditCardValidator ccValidator =
                                  CreditCardValidator();
                              final ccNumResult = ccValidator.validateCCNum(
                                widget.cards[index].cardNumber!,
                              );
                              return CardItem(
                                cardTitle: ccNumResult.ccType.prettyType,
                                cardNumber: widget.cards[index].cardNumber,
                                holderName: widget.cards[index].cardHolderName,
                                expirationDate:
                                    widget.cards[index].expirationDate,
                                cardColor: ccNumResult.ccType.type == TYPE_VISA
                                    ? const Color(0xff2888D2)
                                    : const Color(0xff28C681),
                                onLongPress: null,
                                onTap: () => onCardTap(index),
                              );
                            },
                            shrinkWrap: true,
                          ),
                        ),
                        const SizedBox(height: StyleConsts.padding),
                        CustomButton(
                          onTap: onNewCardTap,
                          title: locale.newCard,
                          width: double.maxFinite,
                          margin: const EdgeInsetsDirectional.only(
                            start: StyleConsts.padding,
                            end: StyleConsts.padding,
                            bottom: StyleConsts.padding,
                          ),
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void onNewCardTap() {
    Navigator.of(context).pop();
    showMaterialModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => NewCardBottomSheet(),
    );
  }

  void onCardTap(int index) {
    BlocProvider.of<SelectCardCubit>(context).selectCard(
      widget.cards[index],
    );
    Navigator.pop(context);
  }
}

class _Header extends StatelessWidget {
  const _Header({
    Key? key,
    required this.locale,
  }) : super(key: key);

  final AppLocalizations locale;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Row(
          children: <Widget>[
            const SizedBox(width: StyleConsts.mediumMargin),
            Text(
              locale.selectCreditCard,
              style: TextStyles.textTitleMediumBold,
            ),
          ],
        ),
        const SizedBox(height: StyleConsts.textMargin),
        CustomRow(
          horizontalMargin: const HorizontalMargin.symmetric(
            margin: StyleConsts.mediumMargin,
          ),
          child: Text(
            locale.selectCreditCardDetail,
            style: TextStyles.textMedium.copyWith(
              color: AppColors.textSubtitleColor,
            ),
          ),
        ),
        const SizedBox(height: StyleConsts.mediumMargin)
      ],
    );
  }
}

class _Handle extends StatelessWidget {
  const _Handle({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      margin: const EdgeInsetsDirectional.only(top: 14, bottom: 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(3.5),
        color: const Color(0xffF1F2F3),
        border: null,
      ),
      width: 85,
      height: 5,
    );
  }
}

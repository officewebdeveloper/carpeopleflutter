import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:keyboard_dismisser/keyboard_dismisser.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

import '../../../../core/app_constants/app_consts.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_field_decoration.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/util/credit_card_formatter.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../../../core/util/validator.dart';
import '../../../../core/widgets/bottom_sheet_handle.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../../domain/entities/credit_card.dart';
import '../bloc/card_operation_bloc.dart';

bool isCardInfoSet = false;

// ignore: must_be_immutable
class NewCardBottomSheet extends StatefulWidget {
  final CreditCard? cardInfo;
  int? cardIndex;

  NewCardBottomSheet({
    Key? key,
    this.cardInfo,
    this.cardIndex,
  }) : super(key: key);

  @override
  State<NewCardBottomSheet> createState() => _NewCardBottomSheetState();
}

class _NewCardBottomSheetState extends State<NewCardBottomSheet> {
  AppLocalizations? _locale;
  TextEditingController? cardNumberController;
  TextEditingController? cardHolderController;
  final formKey = GlobalKey<FormBuilderState>();

  @override
  void initState() {
    super.initState();
    cardNumberController = TextEditingController();
    cardHolderController = TextEditingController();
  }

  @override
  void dispose() {
    cardNumberController!.dispose();
    cardHolderController!.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _locale = AppLocalizations.of(context);

    if (widget.cardInfo != null && !isCardInfoSet) {
      cardHolderController!.text = widget.cardInfo!.cardHolderName!;
      isCardInfoSet = true;
    }

    return WillPopScope(
      onWillPop: AppUtil.onBottomSheetBackPressed,
      child: KeyboardDismisser(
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
                    const BottomSheetHandle(),
                    const SizedBox(height: StyleConsts.padding),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        _Header(cardInfo: widget.cardInfo, locale: _locale),
                        FormBuilder(
                          key: formKey,
                          child: Column(
                            children: [
                              _CardNumberInputField(
                                cardNumberController: cardNumberController,
                              ),
                              _CardHolderInputField(
                                cardHolderController: cardHolderController,
                              ),
                            ],
                          ),
                        ),
                        const CustomDivider(
                          verticalMargin: VerticalMargin.symmetric(
                            margin: StyleConsts.padding,
                          ),
                        ),
                        CustomButton(
                          onTap: onSaveTap,
                          title: _locale!.save,
                          width: double.maxFinite,
                          margin: const EdgeInsets.all(StyleConsts.padding),
                        )
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void onSaveTap() {
    formKey.currentState!.save();
    if (formKey.currentState!.validate()) {
      Navigator.of(context).pop();
      AppUtil.showLoading(context);
      if (widget.cardInfo == null) {
        context.read<CardOperationBloc>().add(
              PostAddCardEvent(
                controller.getUserId,
                {
                  "cardNumber": cardNumberController!.text.trim().replaceAll(
                        ' ',
                        '',
                      ),
                  "cardHolderName": cardHolderController!.text.trim(),
                  "expirationDate": DateTime.now().toIso8601String(),
                },
              ),
            );
      } else {
        context.read<CardOperationBloc>().add(
              PutUpdateCardEvent(
                context,
                controller.getUserId,
                widget.cardInfo!.id,
                {
                  "cardNumber": cardNumberController!.text.trim().replaceAll(
                        ' ',
                        '',
                      ),
                  "cardHolderName": cardHolderController!.text.trim(),
                  "expirationDate": DateTime.now().toIso8601String(),
                },
              ),
            );
      }
    }
  }
}

class _CardNumberInputField extends StatelessWidget {
  const _CardNumberInputField({
    Key? key,
    required this.cardNumberController,
  }) : super(key: key);

  final TextEditingController? cardNumberController;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsetsDirectional.only(
        start: StyleConsts.mediumMargin,
        end: StyleConsts.mediumMargin,
        bottom: StyleConsts.padding,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            margin: const EdgeInsetsDirectional.only(
              start: StyleConsts.textMargin,
              bottom: 2,
            ),
            child: Text(
              AppLocalizations.of(context)!.creditCardNumber,
              style: TextStyles.textMediumBold,
            ),
          ),
          FormBuilderTextField(
            name: "creditCard",
            controller: cardNumberController,
            keyboardType: TextInputType.number,
            maxLength: 19,
            validator: (ccNum) => Validator.validateCreditCardNumber(
              AppLocalizations.of(context)!,
              ccNum,
            ),
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              CardNumberInputFormatter(),
            ],
            decoration: TextFieldDecoration.inputDecoration(
              context,
              AppLocalizations.of(context)!.enterYourCreditCardNumber,
            ),
          ),
        ],
      ),
    );
  }
}

class _CardHolderInputField extends StatelessWidget {
  const _CardHolderInputField({
    Key? key,
    required this.cardHolderController,
  }) : super(key: key);

  final TextEditingController? cardHolderController;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsetsDirectional.only(
        start: StyleConsts.mediumMargin,
        end: StyleConsts.mediumMargin,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            margin: const EdgeInsetsDirectional.only(
              start: StyleConsts.textMargin,
              bottom: 2,
            ),
            child: Text(
              AppLocalizations.of(context)!.cardHolderName,
              style: TextStyles.textMediumBold,
            ),
          ),
          FormBuilderTextField(
            name: "holderName",
            controller: cardHolderController,
            keyboardType: TextInputType.name,
            validator: (value) => Validator.validateName(
              AppLocalizations.of(context)!,
              value,
            ),
            decoration: TextFieldDecoration.inputDecoration(
              context,
              AppLocalizations.of(context)!.enterYourCardHolderName,
            ),
          ),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({
    Key? key,
    required this.cardInfo,
    required this.locale,
  }) : super(key: key);

  final CreditCard? cardInfo;
  final AppLocalizations? locale;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Row(
          children: <Widget>[
            const SizedBox(width: StyleConsts.mediumMargin),
            Container(
              margin: const EdgeInsetsDirectional.only(
                bottom: StyleConsts.textMargin,
              ),
              child: Text(
                cardInfo == null ? locale!.newCard : locale!.editCard,
                style: TextStyles.textTitleMediumBold,
              ),
            ),
          ],
        ),
        Row(
          children: <Widget>[
            const SizedBox(width: StyleConsts.mediumMargin),
            Text(
              locale!.newCardDetail,
              style: TextStyles.textMedium.copyWith(
                color: AppColors.textSubtitleColor,
              ),
            ),
          ],
        ),
        const CustomDivider(
          verticalMargin: VerticalMargin.symmetric(margin: StyleConsts.padding),
        ),
      ],
    );
  }
}

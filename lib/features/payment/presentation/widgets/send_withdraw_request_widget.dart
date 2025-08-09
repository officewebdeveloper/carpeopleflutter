import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/colors/app_colors.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_field_decoration.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/app_util.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../../../core/util/validator.dart';
import '../../../../core/widgets/custom_drop_down.dart';
import '../bloc/card_operation_bloc.dart';
import '../bloc/cards_bloc.dart';
import '../cubit/select_card_cubit.dart';

class SendWithDrawRequestWidget extends StatefulWidget {
  const SendWithDrawRequestWidget({
    Key? key,
    required this.amountController,
    required this.getUserCards,
    required this.cardOperationHandler,
    required this.cardStateHandler,
    required this.cardIdUpdated,
    required this.formKey,
  }) : super(key: key);

  final TextEditingController? amountController;
  final VoidCallback getUserCards;
  final Function(BuildContext context, CardOperationState state)
      cardOperationHandler;
  final Function(BuildContext context, CardsState state) cardStateHandler;
  final Function(String? cardId) cardIdUpdated;
  final GlobalKey<FormBuilderState> formKey;

  @override
  State<SendWithDrawRequestWidget> createState() =>
      _SendWithDrawRequestWidgetState();
}

class _SendWithDrawRequestWidgetState extends State<SendWithDrawRequestWidget> {
  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context);
    return Container(
      margin: const EdgeInsetsDirectional.only(
        start: StyleConsts.mediumMargin,
        end: StyleConsts.mediumMargin,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          BlocListener<CardOperationBloc, CardOperationState>(
            listener: widget.cardOperationHandler,
            child: BlocListener<CardsBloc, CardsState>(
              listener: widget.cardStateHandler,
              child: BlocBuilder<SelectCardCubit, SelectCardState>(
                builder: (context, state) {
                  if (state is SelectCardLoaded) {
                    widget.cardIdUpdated(state.card.id);
                    return CustomDropDown(
                      title: locale!.creditCardNumber,
                      hint: AppUtil.hideCreditCard(state.card.cardNumber),
                      hintColor: AppColors.textSubtitleColor,
                      hintTextStyle: TextStyles.textMedium.copyWith(
                        color: AppColors.textSubtitleColor,
                      ),
                      onTap: widget.getUserCards,
                    );
                  } else {
                    widget.cardIdUpdated("");
                    return CustomDropDown(
                      title: locale!.creditCardNumber,
                      hint: locale.selectYourPreferredCreditCard,
                      onTap: widget.getUserCards,
                      topMargin: 0,
                    );
                  }
                },
              ),
            ),
          ),
          Container(
            margin: const EdgeInsetsDirectional.only(
              start: StyleConsts.margin,
              bottom: 6,
              top: StyleConsts.margin,
            ),
            child: Text(
              locale!.amount,
              style: TextStyles.textMediumBold,
            ),
          ),
          FormBuilder(
            key: widget.formKey,
            child: FormBuilderTextField(
              name: "amount",
              keyboardType: TextInputType.number,
              controller: widget.amountController,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
              ],
              validator: (value) => Validator.validateWithdrawAmount(
                locale,
                value,
                controller.getAccountBalance.toInt(),
              ),
              decoration: TextFieldDecoration.inputDecorationPrefixNum(
                context,
                locale.enterAmount,
                SizedBox(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      Container(
                        margin: const EdgeInsetsDirectional.only(
                            start: StyleConsts.padding),
                        child: Text(
                          locale.currency,
                          style: TextStyles.textMediumBold.copyWith(
                            color: AppColors.textSubtitleColor,
                          ),
                        ),
                      ),
                      Container(
                        margin: const EdgeInsetsDirectional.only(
                          start: StyleConsts.margin,
                          end: StyleConsts.margin,
                        ),
                        height: 18,
                        width: 1,
                        color: AppColors.textSubtitleColor.withOpacity(0.24),
                      )
                    ],
                  ),
                ),
              ),
              //onChanged: widget.onAmountChanged,
            ),
          ),
        ],
      ),
    );
  }
}
